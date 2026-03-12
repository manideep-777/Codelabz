# Docker Setup — CodeLabz

You need Docker Desktop 4.x+ and Git. On Windows, make sure WSL 2 backend is enabled in Docker Desktop settings.

---

## Quick Start

Clone the repo and create a `.env` file in the project root with your Firebase config:

```env
VITE_APP_FIREBASE_API_KEY=your-api-key
VITE_APP_FIREBASE_AUTH_DOMAIN=your-project.firebaseapp.com
VITE_APP_FIREBASE_DATABASE_URL=https://your-project.firebaseio.com
VITE_APP_FIREBASE_PROJECT_ID=your-project-id
VITE_APP_FIREBASE_STORAGE_BUCKET=your-project.appspot.com
VITE_APP_FIREBASE_MESSAGING_SENDER_ID=your-sender-id
VITE_APP_FIREBASE_APP_ID=your-app-id
VITE_APP_FIREBASE_MEASUREMENT_ID=your-measurement-id
```

Then run:

```bash
docker-compose up --build
```

This starts two containers:
- **app** — Vite dev server at http://localhost:5173
- **emulator** — Firebase Emulator Suite at http://localhost:4000

The emulator container downloads Java and Firebase CLI on first run, so give it a minute or two before everything is ready.

To stop: press `Ctrl+C`, then `docker-compose down`.

---

## Available Ports

| Port | Service               |
| ---- | --------------------- |
| 5173 | Vite Dev Server       |
| 4000 | Emulator UI           |
| 9099 | Auth                  |
| 8080 | Firestore             |
| 9000 | Realtime Database     |
| 5001 | Cloud Functions       |
| 9199 | Storage               |
| 8085 | Pub/Sub               |
| 5000 | Hosting               |

---

## Common Commands

```bash
docker-compose up --build          # start everything
docker-compose up --build -d       # start in background
docker-compose logs -f emulator    # tail emulator logs
docker-compose down                # stop containers
docker-compose down -v             # stop and remove volumes
docker-compose build --no-cache    # rebuild from scratch
docker exec -it codelabz-app-1 sh  # shell into app container
```

---

## Note on firebase.json Host Setting

All emulator hosts in `firebase.json` are set to `0.0.0.0` instead of `127.0.0.1`. This is required for Docker — when a process binds to `127.0.0.1` inside a container, Docker's port forwarding can't reach it from outside. Using `0.0.0.0` fixes that.

This doesn't break local development without Docker. Running `firebase emulators:start` still works the same — you just access everything at `localhost` as usual.

---

## Troubleshooting

### Port already in use

Something on your machine is using one of the ports. Find and kill it:

```bash
# Windows PowerShell
netstat -ano | findstr :4000
taskkill /PID <PID> /F
```

### Emulator fails to start

Check if you already have local emulators running — they'll conflict on the same ports. Also check logs with `docker-compose logs emulator`. The first startup takes longer because it downloads emulator JARs.

### Code changes not showing up

The volume mount handles hot reload, but if it stops working, try:

```bash
docker-compose down && docker-compose up --build
```

Also check that Docker Desktop has file sharing enabled for your drive (Settings → Resources → File sharing).
