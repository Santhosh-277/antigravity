# 🚀 Deployment Guide - AI + Blockchain Voting System

This guide will help you deploy your full-stack voting system to production.

## 📋 Prerequisites

- GitHub account
- Vercel account (sign up at [vercel.com](https://vercel.com))
- Render account (sign up at [render.com](https://render.com))
- MongoDB Atlas account (sign up at [mongodb.com/cloud/atlas](https://www.mongodb.com/cloud/atlas))

---

## 🗄️ Step 1: Setup MongoDB Atlas (Database)

1. Go to [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Click **"Try Free"** and create an account
3. Create a **Free Cluster** (M0 Sandbox)
4. Choose a cloud provider and region (closest to you)
5. Wait for cluster creation (2-3 minutes)

### Get Connection String:
1. Click **"Connect"** on your cluster
2. Choose **"Connect your application"**
3. Copy the connection string (looks like):
   ```
   mongodb+srv://username:<password>@cluster0.xxxxx.mongodb.net/?retryWrites=true&w=majority
   ```
4. Replace `<password>` with your actual password
5. Add database name: `mongodb+srv://username:password@cluster0.xxxxx.mongodb.net/voting-system?retryWrites=true&w=majority`

### Whitelist IP Addresses:
1. Go to **Network Access** → **Add IP Address**
2. Click **"Allow Access from Anywhere"** (0.0.0.0/0)
3. Confirm

---

## 🖥️ Step 2: Deploy Backend to Render

### 2.1 Prepare Backend
Make sure your `server/package.json` has a start script:
```json
"scripts": {
  "start": "node index.js",
  "dev": "nodemon index.js"
}
```

### 2.2 Deploy to Render
1. Go to [render.com](https://render.com) and sign in with GitHub
2. Click **"New +"** → **"Web Service"**
3. Connect your GitHub repository
4. Configure:
   - **Name**: `voting-system-backend`
   - **Root Directory**: `server`
   - **Environment**: `Node`
   - **Build Command**: `npm install`
   - **Start Command**: `npm start`
   - **Instance Type**: Free

### 2.3 Add Environment Variables
Click **"Advanced"** → **"Add Environment Variable"**:

```
MONGO_URI=mongodb+srv://username:password@cluster0.xxxxx.mongodb.net/voting-system
JWT_SECRET=your-super-secret-jwt-key-change-this
PORT=5000
EMAIL_USER=your-email@gmail.com
EMAIL_PASS=your-app-password
NODE_ENV=production
```

5. Click **"Create Web Service"**
6. Wait for deployment (5-10 minutes)
7. Copy your backend URL (e.g., `https://voting-system-backend.onrender.com`)

---

## 🌐 Step 3: Deploy Frontend to Vercel

### 3.1 Update API URL
Edit `client/lib/api.ts` or `client/lib/api.js`:

```javascript
const API_URL = process.env.NEXT_PUBLIC_API_URL || 'http://localhost:5000';
```

### 3.2 Deploy to Vercel

**Option A: Using Vercel CLI**
```bash
cd client
npm install -g vercel
vercel login
vercel
```

**Option B: Using Vercel Dashboard**
1. Go to [vercel.com](https://vercel.com)
2. Click **"Add New..."** → **"Project"**
3. Import your GitHub repository
4. Configure:
   - **Framework Preset**: Next.js
   - **Root Directory**: `client`
   - **Build Command**: `npm run build`
   - **Output Directory**: `.next`

### 3.3 Add Environment Variables
In Vercel dashboard → Settings → Environment Variables:

```
NEXT_PUBLIC_API_URL=https://voting-system-backend.onrender.com
```

5. Click **"Deploy"**
6. Wait for deployment (3-5 minutes)
7. Your app will be live at `https://your-project.vercel.app`

---

## 🔧 Step 4: Update CORS Settings

Update `server/index.js` to allow your Vercel frontend:

```javascript
const cors = require('cors');

app.use(cors({
    origin: [
        'http://localhost:3000',
        'https://your-project.vercel.app'  // Add your Vercel URL
    ],
    credentials: true
}));
```

Redeploy backend on Render (it will auto-deploy on git push).

---

## ✅ Step 5: Test Your Deployment

1. Visit your Vercel URL: `https://your-project.vercel.app`
2. Try registering a student
3. Try admin login
4. Test voting functionality

---

## 🔐 Step 6: Create Admin Account

SSH into Render or run locally:
```bash
node server/seedAdmin.js
```

Or use MongoDB Atlas web interface to manually insert admin user.

---

## 📊 Monitoring & Logs

### Render (Backend):
- Dashboard → Your Service → Logs
- View real-time server logs

### Vercel (Frontend):
- Dashboard → Your Project → Deployments → View Function Logs

### MongoDB Atlas:
- Metrics → Monitor database performance
- Collections → View data

---

## 🐛 Troubleshooting

### Backend not connecting to MongoDB:
- Check MongoDB Atlas IP whitelist
- Verify connection string in environment variables
- Check Render logs for errors

### Frontend can't reach backend:
- Verify `NEXT_PUBLIC_API_URL` is set correctly
- Check CORS settings in backend
- Ensure backend is running (check Render dashboard)

### Face-API models not loading:
- Ensure `client/public/models` folder is committed to git
- Check browser console for 404 errors

---

## 🔄 Continuous Deployment

Both Vercel and Render support auto-deployment:

1. Push code to GitHub:
   ```bash
   git add .
   git commit -m "Update feature"
   git push origin main
   ```

2. Vercel and Render will automatically detect changes and redeploy

---

## 💰 Cost Estimate

- **MongoDB Atlas**: Free (M0 tier, 512MB storage)
- **Render**: Free (750 hours/month, sleeps after 15 min inactivity)
- **Vercel**: Free (100GB bandwidth, unlimited deployments)

**Total: $0/month** for hobby projects! 🎉

---

## 📝 Next Steps

1. Set up custom domain (optional)
2. Enable HTTPS (automatic on Vercel/Render)
3. Set up monitoring and alerts
4. Configure backup strategy for MongoDB
5. Implement rate limiting for API

---

## 🆘 Need Help?

- Vercel Docs: https://vercel.com/docs
- Render Docs: https://render.com/docs
- MongoDB Atlas Docs: https://docs.atlas.mongodb.com/

Good luck with your deployment! 🚀
