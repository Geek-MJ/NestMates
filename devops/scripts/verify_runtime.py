import json
import subprocess
from pathlib import Path
root = Path(__file__).resolve().parents[1]
compose = ["docker", "compose", "--env-file", str(root / "release.env"), "-f", str(root / "compose.yaml")]
def get(*args):
    return subprocess.check_output(args, text=True)
def require(cond, label):
    if not cond:
        raise RuntimeError(label)
    print("PASS:", label)
model = json.loads(get(*compose, "config", "--format", "json"))
services = model["services"]
require(set(services) == {"api", "proxy", "mongo"}, "expected service topology")
require(model["networks"]["data"]["internal"], "internal data network")
require(set(services["mongo"]["networks"]) == {"data"}, "MongoDB on data network only")
require(set(services["api"]["networks"]) == {"edge","data"}, "API bridges edge and data")
require(set(services["proxy"]["networks"]) == {"edge"}, "proxy on edge network only")
for name in services:
    cid = get(*compose, "ps", "-q", name).strip()
    x = json.loads(get("docker", "inspect", cid))[0]
    h = x["HostConfig"]
    require(x["State"]["Health"]["Status"] == "healthy", f"{name} healthy")
    require(not h["Privileged"] and "no-new-privileges:true" in h["SecurityOpt"], f"{name} privilege policy")
    require(h["Memory"] > 0 and h["NanoCpus"] > 0 and h["PidsLimit"] > 0, f"{name} bounded resources")
    status = dict(l.split(":",1) for l in get("docker","exec",cid,"cat","/proc/1/status").splitlines() if ":" in l)
    uid = int(status["Uid"].split()[0])
    require(uid != 0 and int(status["CapEff"].strip(),16)==0 and status["NoNewPrivs"].strip()=="1", f"{name} PID1 non-root, zero effective capabilities and no privilege escalation")
    require(not any(m["Destination"] == "/var/run/docker.sock" for m in x["Mounts"]), f"{name} no Docker socket")
    if name == "proxy":
        require(set(h["PortBindings"]) == {"8080/tcp"} and h["PortBindings"]["8080/tcp"] == [{"HostIp":"127.0.0.1","HostPort":"8081"}], "proxy loopback port only")
    else:
        require(not h["PortBindings"], f"{name} no host port")
    if name in {"api","proxy"}:
        require(h["ReadonlyRootfs"] and "ALL" in h["CapDrop"], f"{name} hardened read-only root")
        denied = subprocess.run(["docker","exec",cid,"sh","-c","touch /etc/devops-write-probe"],capture_output=True)
        require(denied.returncode != 0, f"{name} root write denied")
        require(subprocess.run(["docker","exec",cid,"sh","-c","touch /tmp/devops-probe && rm /tmp/devops-probe"],capture_output=True).returncode == 0, f"{name} writable temporary filesystem")
    if name == "api":
        env_keys={i.split("=",1)[0] for i in x["Config"]["Env"]}
        require(not {"JWT_SECRET","MONGODB_URI","MONGO_APP_PASSWORD"}.intersection(env_keys), "API secrets not in container environment")
        for path in ["/run/secrets/jwt_secret","/run/secrets/mongo_app_password"]:
            require(any(m["Destination"]==path and not m["RW"] for m in x["Mounts"]), "read-only secret mount "+path)
        require(subprocess.run(["docker","exec",cid,"sh","-c","test -r /run/secrets/jwt_secret && test -r /run/secrets/mongo_app_password"]).returncode==0, "non-root API reads protected file secrets")
print("PASS: runtime security contract")
