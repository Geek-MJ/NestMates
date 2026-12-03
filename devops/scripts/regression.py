import json
import os
import secrets
import subprocess
import time
import urllib.request
from pathlib import Path

root = Path(__file__).resolve().parents[1]
compose = ["docker", "compose", "--env-file", os.environ.get("NEST_RELEASE_FILE", str(root / "release.env")), "-f", str(root / "compose.yaml")]
base = "http://127.0.0.1:8081"
def call(path, body=None, token=None):
    headers = {"Content-Type": "application/json"}
    if token:
        headers["Authorization"] = "Bearer " + token
    req = urllib.request.Request(base + path, data=json.dumps(body).encode() if body is not None else None, headers=headers)
    with urllib.request.urlopen(req, timeout=15) as res:
        return res.status, json.load(res)
def cid(service):
    return subprocess.check_output(compose + ["ps", "-q", service], text=True).strip()
def run(*args):
    subprocess.run(compose + list(args), check=True)
email = f"rehearsal-{secrets.token_hex(5)}@example.test"
password = secrets.token_hex(18) + "Aa1"
status, data = call("/api/auth/register", {"name":"DevOps Rehearsal","email":email,"password":password,"acceptPrivacy":True})
assert status == 201
token = data["token"]
status, profile = call("/api/users/me", token=token)
assert status == 200 and profile["email"] == email
before = {s: cid(s) for s in ("api", "mongo", "proxy")}
run("up", "-d", "--no-build", "--no-deps", "--force-recreate", "--wait", "--wait-timeout", "90", "api")
for _ in range(20):
    try:
        assert call("/api/users/me", token=token)[1]["email"] == email
        break
    except Exception:
        time.sleep(2)
else:
    raise RuntimeError("Account not recovered")
after = {s: cid(s) for s in before}
assert before["api"] != after["api"] and before["mongo"] == after["mongo"] and before["proxy"] == after["proxy"]
assert call("/api/auth/login", {"email":email,"password":password})[0] == 200
print("PASS: synthetic registered account survives API-only recreation and login; MongoDB and proxy IDs unchanged.")
