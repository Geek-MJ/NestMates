import { readFileSync, writeFileSync } from 'node:fs';

// Apply only inside the Docker image; never modify the production source tree.
const edits = [
  {
    "path": "src/app.js",
    "replacements": [
      [
        "import cors from 'cors';",
        "import { getDatabaseState } from './config/database.js';\nimport cors from 'cors';"
      ],
      [
        "  app.use('/api', api);",
        "  app.get('/healthz', (_req, res) => res.json({ status: 'ok' }));\n  app.get('/readyz', (_req, res) => {\n    const connected = getDatabaseState() === 'connected';\n    res.status(connected ? 200 : 503).json({ status: connected ? 'ready' : 'not_ready' });\n  });\n  app.get('/version', (_req, res) => res.json({\n    application: 'nestmates', git_sha: process.env.RELEASE_GIT_SHA ?? 'local',\n    version: process.env.RELEASE_VERSION ?? 'development',\n  }));\n  app.use('/api', api);"
      ]
    ]
  },
  {
    "path": "src/config/env.js",
    "replacements": [
      [
        "const DURATION_PATTERN",
        "import { readFileSync } from 'node:fs';\nconst DURATION_PATTERN"
      ],
      [
        "  const mongodbUri = readString(env, 'MONGODB_URI');",
        "  function secret(name) {\n    const file = readString(env, name + '_FILE');\n    return file ? readFileSync(file, 'utf8').trim() : readString(env, name);\n  }\n  const databasePassword = secret('MONGO_APP_PASSWORD');\n  const mongodbUri = databasePassword\n    ? 'mongodb://nestmates:' + encodeURIComponent(databasePassword) + '@mongo:27017/nestmates?authSource=nestmates'\n    : readString(env, 'MONGODB_URI');"
      ],
      [
        "const jwtSecret = readString(env, 'JWT_SECRET');",
        "const jwtSecret = secret('JWT_SECRET');"
      ]
    ]
  }
];

for (const { path, replacements } of edits) {
  let source = readFileSync(path, 'utf8');
  for (const [before, after] of replacements) {
    if (source.split(before).length !== 2) throw new Error('Docker runtime adaptation no longer matches ' + path);
    source = source.replace(before, () => after);
  }
  writeFileSync(path, source);
}
