# 🗳️ AI + Blockchain Enabled Smart Online Voting System

A secure, transparent, and modern online voting platform that combines **AI-powered biometric verification** with **blockchain technology** to ensure vote integrity and prevent fraud.

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Node](https://img.shields.io/badge/node-%3E%3D16.0.0-brightgreen)
![Next.js](https://img.shields.io/badge/Next.js-14-black)

---

## ✨ Features

### 🤖 AI-Powered Biometric Authentication
- **Face Recognition**: Real-time face detection and verification using Face-API.js
- **Liveness Detection**: Prevents photo-based fraud
- **Secure Enrollment**: Face descriptors stored securely in database

### ⛓️ Blockchain Integration
- **Immutable Records**: Votes stored on Ethereum blockchain
- **Transparency**: Publicly verifiable vote counts
- **Smart Contracts**: Automated vote tallying using Solidity

### 🔐 Multi-Factor Security
- **Email OTP Verification**: One-time passwords for registration
- **Password Hashing**: Bcrypt encryption for user credentials
- **JWT Authentication**: Secure session management
- **Role-Based Access**: Separate admin and student portals

### 📊 Real-Time Dashboard
- **Live Results**: Real-time vote counting
- **Analytics**: Voter turnout and participation metrics
- **Admin Controls**: Manage elections and candidates

---

## 🛠️ Technology Stack

### Frontend
- **Framework**: Next.js 14 (React 18)
- **Language**: TypeScript
- **Styling**: Tailwind CSS
- **AI**: Face-API.js
- **Camera**: react-webcam

### Backend
- **Runtime**: Node.js
- **Framework**: Express.js
- **Database**: MongoDB
- **Authentication**: JWT, Bcrypt
- **Email**: Nodemailer

### Blockchain
- **Platform**: Ethereum
- **Framework**: Hardhat
- **Language**: Solidity
- **Network**: Local/Testnet

---

## 📁 Project Structure

```
voting-system/
├── client/                 # Next.js frontend
│   ├── app/               # App router pages
│   ├── components/        # Reusable components
│   ├── lib/              # Utilities and API client
│   └── public/           # Static assets & AI models
├── server/                # Express backend
│   ├── controllers/      # Route handlers
│   ├── models/          # MongoDB schemas
│   ├── routes/          # API routes
│   └── utils/           # Helper functions
├── blockchain/           # Hardhat project
│   ├── contracts/       # Solidity smart contracts
│   ├── scripts/         # Deployment scripts
│   └── test/           # Contract tests
└── docs/                # GitHub Pages landing page
```

---

## 🚀 Quick Start

### Prerequisites
- Node.js >= 16.0.0
- MongoDB (local or Atlas)
- Git

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/YOUR_USERNAME/voting-system.git
cd voting-system
```

2. **Install dependencies**
```bash
# Backend
cd server
npm install

# Frontend
cd ../client
npm install

# Blockchain
cd ../blockchain
npm install
```

3. **Configure environment variables**

Create `server/.env`:
```env
MONGO_URI=mongodb://localhost:27017/voting-system
JWT_SECRET=your-super-secret-jwt-key
PORT=5000
EMAIL_USER=your-email@gmail.com
EMAIL_PASS=your-app-password
```

4. **Run the application**

```bash
# Terminal 1 - Backend
cd server
npm run dev

# Terminal 2 - Frontend
cd client
npm run dev

# Terminal 3 - Blockchain (optional)
cd blockchain
npx hardhat node
```

5. **Access the application**
- Frontend: http://localhost:3000
- Backend: http://localhost:5000
- Admin Login: `admin` / `admin123`

---

## 📖 Documentation

- [Deployment Guide](DEPLOYMENT.md) - Deploy to Vercel & Render
- [GitHub Setup](GITHUB_SETUP.md) - Push to GitHub
- [API Documentation](docs/API.md) - Backend API reference (coming soon)

---

## 🎯 Usage

### For Students (Voters)
1. Register with email and biometric enrollment
2. Verify email via OTP
3. Login with credentials + face verification
4. Cast vote for preferred candidate
5. View confirmation on blockchain

### For Administrators
1. Login with admin credentials
2. Create and manage elections
3. Add/remove candidates
4. Monitor real-time results
5. Export vote data

---

## 🔒 Security Features

- ✅ Biometric verification prevents impersonation
- ✅ Blockchain ensures vote immutability
- ✅ Email OTP prevents automated registrations
- ✅ Password hashing protects credentials
- ✅ JWT tokens secure API endpoints
- ✅ CORS protection prevents unauthorized access
- ✅ Input validation prevents injection attacks

---

## 🧪 Testing

```bash
# Backend tests
cd server
npm test

# Frontend tests
cd client
npm test

# Smart contract tests
cd blockchain
npx hardhat test
```

---

## 📦 Deployment

See [DEPLOYMENT.md](DEPLOYMENT.md) for detailed deployment instructions to:
- **Frontend**: Vercel (Free)
- **Backend**: Render (Free)
- **Database**: MongoDB Atlas (Free)
- **Landing Page**: GitHub Pages (Free)

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

**Your Name**
- GitHub: [@YOUR_USERNAME](https://github.com/YOUR_USERNAME)
- Email: your.email@example.com

---

## 🙏 Acknowledgments

- Face-API.js for biometric recognition
- Hardhat for blockchain development
- Next.js team for the amazing framework
- MongoDB for database solutions

---

## 📞 Support

For issues and questions:
- 🐛 [Report a Bug](https://github.com/YOUR_USERNAME/voting-system/issues)
- 💡 [Request a Feature](https://github.com/YOUR_USERNAME/voting-system/issues)
- 📧 Email: support@example.com

---

**⭐ Star this repository if you found it helpful!**
