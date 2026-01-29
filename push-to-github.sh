#!/bin/bash

# E-Learning Management System - GitHub Push Script
# Usage: bash push-to-github.sh rithin-0408

if [ -z "$1" ]; then
    echo "Usage: bash push-to-github.sh <github-username>"
    echo "Example: bash push-to-github.sh rithin-0408"
    exit 1
fi

GITHUB_USERNAME=$1
REPO_NAME="elms"

echo "================================================"
echo "  E-Learning Management System - GitHub Push"
echo "================================================"
echo ""
echo "GitHub Username: $GITHUB_USERNAME"
echo "Repository: $REPO_NAME"
echo ""

# Check if Git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed."
    echo ""
    echo "Install Git:"
    echo "1. macOS: xcode-select --install"
    echo "2. Then: brew install git"
    echo "3. Or download from: https://git-scm.com/download/mac"
    exit 1
fi

echo "✅ Git found: $(git --version)"
echo ""

# Configure Git
echo "📝 Configuring Git..."
git config --global user.name "Rithin"
git config --global user.email "rithin.dev@example.com"

# Initialize repository
echo "🔧 Initializing Git repository..."
git init
git add .

# Create commit
echo "📦 Creating initial commit..."
git commit -m "Initial commit: E-Learning Management System

Features:
- Java console application with 20 source files
- 3000+ lines of production-quality code
- Role-based authentication (Admin, Instructor, Student)
- Course management and lesson delivery
- Quiz system with score tracking
- Web UI designs (3 modern responsive interfaces)
- File-based data persistence
- JAR packaging for standalone deployment
- Comprehensive documentation
- Cross-platform deployment scripts"

# Add remote
echo "🔗 Adding GitHub remote..."
git remote add origin https://github.com/$GITHUB_USERNAME/$REPO_NAME.git

# Rename branch to main
echo "📌 Setting main branch..."
git branch -M main

# Push to GitHub
echo ""
echo "🚀 Ready to push! Run this command:"
echo ""
echo "git push -u origin main"
echo ""
echo "You will be prompted to authenticate:"
echo "- Use your GitHub username and Personal Access Token (not password)"
echo "- Create token at: https://github.com/settings/tokens"
echo ""

read -p "Continue with push? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    git push -u origin main
    echo ""
    echo "✅ Successfully pushed to GitHub!"
    echo "Repository: https://github.com/$GITHUB_USERNAME/$REPO_NAME"
else
    echo "Push cancelled."
fi
