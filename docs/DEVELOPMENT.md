# Development guide

## Architecture

```mermaid
flowchart LR
    U[Browser] --> F[React / Vite on Vercel]
    F <-->|REST and Socket.IO| B[Express on Render]
    B <-->|Mongoose and GridFS| D[(MongoDB Atlas)]
    B <-->|Translation| T[Google Cloud Translation]
```

The React frontend calls the Express API with Axios. The JWT is kept in `localStorage` as `nestmates.token` and sent as a Bearer token. Household membership is verified on protected routes. Chat uses authenticated Socket.IO connections and per-household rooms. Messages are stored in their original language; translation is optional, requested per message and target language, and never overwrites the original. Documents are uploaded with Multer, validated as PDF/JPEG/PNG (up to 10 MB), and stored in GridFS.

## Project layout

```text
frontend/
  src/pages/           Auth, households, expenses, calendar, documents, tasks, chat
  src/i18n/locales/     English and French translations
  src/api/             Axios API client
  src/socket/          Socket.IO client
server/
  src/modules/         Feature routes, controllers, services
  src/models/          Mongoose models
  src/realtime/        Socket.IO server
  src/services/        Authentication, email, translation
  src/seed/            Optional local development seed
  test/                API tests
.github/workflows/ci.yml
```

## Requirements

Install Git, Node.js 22.13 or newer (the root `.nvmrc` uses Node 22), and MongoDB 7 or 8. The frontend and backend have separate npm dependencies.

```bash
git clone https://github.com/Geek-MJ/NestMates.git
cd NestMates
cd server && npm install
cd ../frontend && npm install
cd ..
cp server/.env.example server/.env
cp frontend/.env.example frontend/.env
```

Set `MONGODB_URI` and `JWT_SECRET` (at least 32 characters) in `server/.env`. To generate a secret:

```bash
node -e "console.log(require('node:crypto').randomBytes(48).toString('base64url'))"
```

For local development:

```env
MONGODB_URI=mongodb://127.0.0.1:27017/nestmates-dev
FRONTEND_ORIGIN=http://localhost:5173
```

A Google Cloud Translation API key is needed only for translations. Keep `GOOGLE_TRANSLATE_API_KEY` in the server environment, never the frontend. The backend still runs without it. SMTP settings (`SMTP_HOST`, `SMTP_USER`, `SMTP_PASSWORD`, `MAIL_FROM`) are optional but required for password-reset email. Without `SMTP_HOST`, that endpoint returns 503.

Vite proxies `/api` and `/socket.io` to `DEV_API_TARGET` (default `http://localhost:3000`). Set `VITE_API_URL` only when a production frontend needs an external API origin.

## Run locally

Start MongoDB, then in separate terminals:

```bash
cd server
npm run dev
```

```bash
cd frontend
npm run dev
```

Frontend: http://localhost:5173 · API health: http://localhost:3000/api/health

`npm run dev` loads `server/.env`; `npm start` expects the hosting environment to supply variables.

## Optional development seed

```bash
cd server
npm run seed:dev
```

This seed is **not** run on server startup. It refuses database names without `dev` or with `prod`, and requires exactly one existing household with two members. It inserts example expenses, events, tasks, PDFs, and bilingual chat; it does not create user accounts. Remove seeded records with `npm run seed:dev -- --remove`.

## Checks

```bash
cd frontend
npm run lint
npm run build
```

```bash
cd server
npm run lint
MONGODB_URI_TEST=mongodb://127.0.0.1:27017/nestmates-test npm test
```

Server tests use a disposable MongoDB database and **clear the database** named in `MONGODB_URI_TEST`, whose name must contain `test`. Alternatively, configure `server/.env.test` (gitignored). The frontend has no test script. The Vite build outputs `frontend/dist/` (gitignored).

The GitHub workflow `.github/workflows/ci.yml` runs frontend lint/build and server lint/tests on pushes to `main` and pull requests, using a MongoDB 8 container.

## API and security notes

Chat history is loaded with `GET /api/households/:id/messages`, real-time sending uses `chat:send`, and translation uses `POST /api/households/:id/messages/:messageId/translate` with `{"targetLanguage":"en"}` or `"fr"`. Chat sending is limited to 10 messages per user per 10 seconds.

Passwords use bcrypt cost 12; JWTs are HS256 signed. The API uses Helmet, authentication rate limiting, and `FRONTEND_ORIGIN`-based CORS. Document access requires household membership, and uploaded files are checked by header as well as type. Secrets belong in server-side environment variables.

See [Security](../.github/SECURITY.md) for credential-handling guidance.
