#!/bin/bash

echo "🔧 Fixing security vulnerabilities and preparing deployment..."

# Install dependencies
echo "📦 Installing dependencies..."
npm install

# Fix security vulnerabilities
echo "🔒 Running security audit..."
npm audit fix --force

# Generate Prisma client
echo "🗄️ Generating Prisma client..."
npm run db:generate

# Build the project
echo "🏗️ Building the project..."
npm run build

echo "✅ All fixes applied! Ready for deployment."
echo ""
echo "🚀 To deploy to Vercel:"
echo "1. Push your changes to GitHub"
echo "2. Go to vercel.com"
echo "3. Import your repository"
echo "4. Set environment variables from .env.example"
echo "5. Deploy!"
echo ""
echo "📋 Required environment variables:"
echo "- DATABASE_URL (PostgreSQL)"
echo "- JWT_SECRET"
echo "- STRIPE_SECRET_KEY"
echo "- NEXTAUTH_SECRET"
echo "- NEXTAUTH_URL" 
echo "- And others from .env.example"