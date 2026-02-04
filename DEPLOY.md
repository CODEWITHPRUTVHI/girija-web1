# Deployment Guide for Girija Enterprises Marketplace

Your application is now configured for deployment on any Node.js hosting service.
We recommend **Render** or **Railway** for easy, free/cheap deployment.

## 1. Preparation (Already done by Agent)
- `package.json` now has a start script: `node backend/server.js`
- `vite.config.js` is configured with a proxy for local development.
- `backend/server.js` is configured to serve the frontend `dist` folder in production.
- Frontend API calls use relative paths (`/api/...`) instead of hardcoded `localhost`.

## 2. Deploy on Render.com (Recommended)
1.  **Push your code to GitHub**.
2.  Log in to [Render](https://render.com/).
3.  Click **New +** -> **Web Service**.
4.  Connect your GitHub repository.
5.  Configure the service:
    - **Name**: `web-girija` (or whatever you like)
    - **Runtime**: `Node`
    - **Build Command**: `npm install && npm run build`
    - **Start Command**: `npm start`
6.  Click **Create Web Service**.

## 3. Deploy on Railway.app
1.  **Push your code to GitHub**.
2.  Log in to [Railway](https://railway.app/).
3.  Click **New Project** -> **Deploy from GitHub repo**.
4.  Select your repository.
5.  Railway usually auto-detects `npm start`.
6.  If needed, go to Settings -> Build Command: `npm install && npm run build`.

## Note on Database
This app uses `SQLite` (`girija.db`).
- On **Render (Free Tier)**: The filesystem is ephemeral. This means `girija.db` will be **reset/deleted** every time you redeploy or the server restarts.
- **For Persistent Data**: You should upgrade to a persistent disk (Render Paid) or switch to a hosted database like **PostgreSQL** or **MongoDB** for production.
- **Photos/Uploads**: Similarly, uploaded photos in `backend/uploads` will be lost on restart. Consider using a cloud storage service like **Cloudinary** or **AWS S3** for production image storage.
