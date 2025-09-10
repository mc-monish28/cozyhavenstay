# CozyHaven Stay - Render Deployment Guide

## 🚀 Deploy to Render

### Prerequisites
- GitHub repository with your code
- Render account (free tier available)

### Step 1: Push to GitHub
```bash
git add .
git commit -m "Add Docker configuration for Render deployment"
git push origin main
```

### Step 2: Deploy on Render

#### Option A: Using render.yaml (Recommended)
1. Go to [Render Dashboard](https://dashboard.render.com)
2. Click "New +" → "Blueprint"
3. Connect your GitHub repository
4. Render will automatically detect the `render.yaml` file
5. Click "Apply" to deploy

#### Option B: Manual Setup
1. Go to [Render Dashboard](https://dashboard.render.com)
2. Click "New +" → "Web Service"
3. Connect your GitHub repository
4. Configure:
   - **Name**: cozyhaven-stay
   - **Environment**: Docker
   - **Dockerfile Path**: ./Dockerfile
   - **Plan**: Free
   - **Region**: Oregon (US West)

### Step 3: Environment Variables
Set these in Render dashboard under "Environment":

```
SPRING_PROFILES_ACTIVE=production
JWT_SECRET=your-secret-key-here
JWT_EXPIRATION=604800000
ALLOWED_ORIGINS=https://your-frontend-domain.com
```

### Step 4: Database Setup
For production, consider using:
- **Render PostgreSQL** (recommended)
- **External MySQL service** (like PlanetScale, AWS RDS)

Update `application-production.properties` with your database URL.

### Step 5: Health Check
Your app will be available at:
- **Health Check**: `https://your-app-name.onrender.com/actuator/health`
- **Main App**: `https://your-app-name.onrender.com`

## 🔧 Local Development

### Run with Docker Compose
```bash
docker-compose up -d
```

### Run with Maven
```bash
./mvnw spring-boot:run
```

## 📝 Notes
- Free tier has limitations (sleeps after inactivity)
- Consider upgrading to paid plan for production
- Monitor logs in Render dashboard
- Set up custom domain if needed

## 🐛 Troubleshooting
- Check Render logs for errors
- Verify environment variables
- Ensure database is accessible
- Check health check endpoint
