# NestMates

A bilingual household management app built for an ESILV Software Engineering project. Share expenses, tasks, events, documents, and chat with your housemates in one place.

**[Live app](https://nest-mates.vercel.app/)** · **[API health](https://nestmates-api.onrender.com/api/health)** · **[Documentation](docs/)**

## Demo

https://github.com/user-attachments/assets/368dc7d7-fdf2-405f-97aa-33f0bcb56c76

## Features

- Household invitations and member management
- Shared expenses, balances and settlements
- Calendar, tasks, and private document storage
- Real-time chat with optional French–English translation
- English and French interface

## Tech stack

**Frontend:** React, Vite, React Router, Socket.IO, i18next  
**Backend:** Node.js, Express, Socket.IO, JWT  
**Data:** MongoDB Atlas, Mongoose, GridFS  
**Hosting:** Vercel (frontend), Render (API)

## Run locally

Requires **Node.js 22** and **MongoDB**.

```bash
git clone https://github.com/Geek-MJ/NestMates.git
cd NestMates
cp server/.env.example server/.env
cp frontend/.env.example frontend/.env
cd server && npm install
cd ../frontend && npm install
```

Set `MONGODB_URI` and a `JWT_SECRET` of at least 32 characters in `server/.env`. Start MongoDB, then run `npm run dev` in **both** `server/` and `frontend/` (separate terminals). Open http://localhost:5173.

Full setup, tests, and architecture: **[Development guide](docs/DEVELOPMENT.md)**.

## Project documents

[BRD](docs/NestMates_BRD.docx) · [SRS](docs/NestMates_SRS.docx) · [SDD](docs/NestMates_SDD.docx)

ESILV · Group ESILV-4-A4-PAR-ST-CDOF2 · Professor RIAHI Kenza  
[Contributing](.github/CONTRIBUTING.md) · [Security](.github/SECURITY.md)

## Docker DevOps use case

The separate devops-usecase branch applies the Docker Delivery coursework to an isolated local NestMates stack. See [DevOps guide](devops/README.md) for all six TDs, operational scripts, release evidence and security limitations.
