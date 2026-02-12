# 📤 GitHub Setup Guide

Follow these steps to push your voting system to GitHub.

## 🎯 Step 1: Create GitHub Repository

1. Go to [github.com](https://github.com) and log in
2. Click the **"+"** icon (top right) → **"New repository"**
3. Fill in the details:
   - **Repository name**: `voting-system` (or your preferred name)
   - **Description**: "AI + Blockchain Enabled Smart Online Voting System"
   - **Visibility**: Choose Public or Private
   - ⚠️ **DO NOT** check "Initialize with README" (your project already has files)
4. Click **"Create repository"**
5. **Keep this page open** - you'll need the commands shown

---

## 💻 Step 2: Push Your Code to GitHub

### Option A: Using Command Prompt (Recommended for Windows)

Open **Command Prompt** (not PowerShell) and run:

```cmd
cd "c:\Users\santh\OneDrive\Desktop\voting system"

git init
git add .
git commit -m "Initial commit: AI + Blockchain Voting System"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/voting-system.git
git push -u origin main
```

**Replace `YOUR_USERNAME`** with your actual GitHub username!

### Option B: Using VS Code

1. Open your project in VS Code
2. Click the **Source Control** icon (left sidebar, 3rd icon)
3. Click **"Initialize Repository"**
4. Click **"+"** next to "Changes" to stage all files
5. Enter commit message: `Initial commit: AI + Blockchain Voting System`
6. Click **✓ Commit**
7. Click **"Publish Branch"**
8. Sign in to GitHub when prompted
9. Choose repository name and visibility

---

## 🔑 Step 3: Authentication

When prompted for credentials:

### Option 1: Personal Access Token (Recommended)
1. Go to GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Click **"Generate new token (classic)"**
3. Name it: `Voting System Deployment`
4. Select scopes: ✅ `repo` (full control)
5. Click **"Generate token"**
6. **Copy the token** (you won't see it again!)
7. Use this as your password when pushing

### Option 2: GitHub CLI
```cmd
gh auth login
```
Follow the prompts to authenticate.

---

## 🌐 Step 4: Enable GitHub Pages (Optional)

To host the landing page:

1. Go to your repository on GitHub
2. Click **Settings** → **Pages**
3. Under "Source", select: **Deploy from a branch**
4. Branch: `main`
5. Folder: `/docs`
6. Click **Save**
7. Wait 2-3 minutes
8. Your landing page will be live at: `https://YOUR_USERNAME.github.io/voting-system/`

---

## ✅ Step 5: Verify Your Push

1. Refresh your GitHub repository page
2. You should see all your files uploaded
3. Check that `.env` files are **NOT** visible (they're in `.gitignore`)

---

## 🔒 Important Security Notes

### Files That Should NOT Be Pushed:
- ✅ `.env` files (already in `.gitignore`)
- ✅ `node_modules/` folders (already in `.gitignore`)
- ✅ Database credentials
- ✅ API keys

### Files That SHOULD Be Pushed:
- ✅ Source code (`.js`, `.jsx`, `.ts`, `.tsx`)
- ✅ Configuration files (`package.json`, `hardhat.config.js`)
- ✅ Documentation (`README.md`, `DEPLOYMENT.md`)
- ✅ Public assets (images, models)

---

## 📝 Step 6: Update README (Optional)

Create or update `README.md` in your project root:

```markdown
# AI + Blockchain Voting System

Secure online voting platform with biometric verification and blockchain technology.

## Features
- 🤖 AI-powered face recognition
- ⛓️ Blockchain-based vote storage
- 🔐 Multi-factor authentication
- 📊 Real-time results dashboard

## Tech Stack
- Frontend: Next.js, React, TypeScript
- Backend: Node.js, Express, MongoDB
- Blockchain: Hardhat, Solidity
- AI: Face-API.js

## Setup
See [DEPLOYMENT.md](DEPLOYMENT.md) for deployment instructions.

## License
MIT
```

Commit and push:
```cmd
git add README.md
git commit -m "Add README"
git push
```

---

## 🐛 Troubleshooting

### Error: "fatal: not a git repository"
```cmd
git init
```

### Error: "remote origin already exists"
```cmd
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/voting-system.git
```

### Error: "failed to push some refs"
```cmd
git pull origin main --allow-unrelated-histories
git push -u origin main
```

### PowerShell Execution Policy Error
Use **Command Prompt** instead, or run PowerShell as Administrator:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

---

## 🎉 Next Steps

After pushing to GitHub:
1. ✅ Deploy frontend to Vercel (see `DEPLOYMENT.md`)
2. ✅ Deploy backend to Render (see `DEPLOYMENT.md`)
3. ✅ Set up MongoDB Atlas (see `DEPLOYMENT.md`)
4. ✅ Update landing page with live URL
5. ✅ Share your project! 🚀

---

## 📞 Need Help?

- GitHub Docs: https://docs.github.com
- Git Basics: https://git-scm.com/book/en/v2/Getting-Started-Git-Basics
- GitHub Support: https://support.github.com

Happy coding! 🎊
