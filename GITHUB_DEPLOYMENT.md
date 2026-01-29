# GitHub Deployment Guide

## Prerequisites

Before pushing to GitHub, ensure you have:

1. **Git installed** on your system
2. **GitHub account** at github.com
3. **SSH key or Personal Access Token** configured

---

## Step 1: Install Git

### macOS
Since Xcode Command Line Tools are needed:

```bash
# Option A: Install via Xcode Command Line Tools
xcode-select --install

# Option B: Install via Homebrew (after installing Homebrew)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install git
```

### Verify Installation
```bash
git --version
```

---

## Step 2: Create GitHub Repository

1. Go to **github.com** and sign in
2. Click **+** icon → **New repository**
3. Fill in:
   - **Repository name:** `elms` or `e-learning-management-system`
   - **Description:** E-Learning Management System with Java backend and web UI
   - **Visibility:** Public (or Private)
   - **DO NOT** initialize with README (we have our own)
4. Click **Create repository**

You'll see instructions like:
```
git remote add origin https://github.com/YOUR_USERNAME/elms.git
git branch -M main
git push -u origin main
```

---

## Step 3: Configure Git Locally

```bash
# Set your Git identity
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

---

## Step 4: Initialize and Push to GitHub

Navigate to your project and run:

```bash
cd "/Users/rithin/Desktop/E Learnig Management System"

# Initialize git repository
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: Complete E-Learning Management System

- Java backend with 20 source files (3000+ lines)
- 7 model classes for data entities
- 7 service classes for business logic
- 2 utility classes for I/O handling
- 4 module classes for UI (Admin, Instructor, Student, Main)
- File-based data persistence with 7 data files
- Authentication system with role-based access control
- Web UI layer with 3 modern responsive designs
- Comprehensive documentation (9 files)
- Deployment scripts for multiple platforms
- JAR packaging ready for distribution

Features:
✓ Course creation and management
✓ Student enrollment with duplicate prevention
✓ Quiz system with multiple-choice questions
✓ Score tracking and analytics
✓ User management (Admin, Instructor, Student)
✓ Lesson content delivery
✓ Progress tracking"

# Add GitHub as remote (replace USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/elms.git

# Rename branch to main (if needed)
git branch -M main

# Push to GitHub
git push -u origin main
```

---

## Step 5: Verify on GitHub

1. Go to your repository on github.com
2. Verify all files appear correctly:
   - ✅ `src/` directory with all Java files
   - ✅ `web-ui/` directory with HTML designs
   - ✅ `data/` directory
   - ✅ `build/` directory with JAR
   - ✅ All documentation files
   - ✅ Deployment scripts

---

## Quick Command Reference

```bash
# Check status
git status

# View commit history
git log

# View remote configuration
git remote -v

# Make updates after pushing
git add .
git commit -m "Your message"
git push origin main

# Clone to another location (backup)
git clone https://github.com/YOUR_USERNAME/elms.git
```

---

## Creating a .gitignore File

Before pushing, you may want to exclude certain files:

```bash
cd "/Users/rithin/Desktop/E Learnig Management System"

# Create .gitignore file
cat > .gitignore << 'EOF'
# IDE
.vscode/
.idea/
*.swp
*.swo

# Build artifacts
bin/
build/
*.class
*.jar
*.log

# Data files (optional - exclude actual data)
data/users.txt
data/courses.txt
data/lessons.txt
data/quizzes.txt
data/quiz_questions.txt
data/enrollments.txt
data/quiz_attempts.txt

# OS
.DS_Store
Thumbs.db

# Temporary
*.tmp
*.temp
EOF

git add .gitignore
git commit -m "Add .gitignore file"
```

---

## Troubleshooting

### "fatal: not a git repository"
```bash
cd "/Users/rithin/Desktop/E Learnig Management System"
git init
```

### "fatal: Could not read from remote repository"
- Check SSH key is configured: `ssh -T git@github.com`
- Or use HTTPS instead of SSH
- Check GitHub Personal Access Token permissions

### "rejected - non-fast-forward"
```bash
# Pull latest changes first
git pull origin main --rebase
git push origin main
```

### Too many files or size issues
- Ensure `.gitignore` excludes large files
- JAR files (25-30KB) are fine
- Exclude data files if needed

---

## Making Updates After Initial Push

Once pushed to GitHub, keep it updated:

```bash
# Make changes locally
# ... edit files ...

# Stage changes
git add .

# Commit with message
git commit -m "Describe your changes"

# Push to GitHub
git push origin main
```

---

## Repository Structure on GitHub

Your repository will contain:

```
elms/
├── README.md                    # Main documentation
├── QUICKSTART.md               # Quick start guide
├── ARCHITECTURE.md             # System architecture
├── API_REFERENCE.md            # API documentation
├── PROJECT_SUMMARY.md          # Project overview
├── DEPLOYMENT_GUIDE.md         # Deployment instructions
├── DEPLOYMENT_READY.md         # Ready status
├── FILE_INVENTORY.md           # File listing
├── START_HERE.txt              # First file to read
├── INDEX.md                    # Navigation guide
│
├── src/                        # Java source code
│   ├── model/                 # 7 model classes
│   ├── service/               # 7 service classes
│   ├── util/                  # 2 utility classes
│   └── main/                  # 4 main/module classes
│
├── web-ui/                    # Web UI designs
│   ├── student-learning-portal.html
│   ├── course-builder.html
│   ├── admin-dashboard.html
│   └── README.md
│
├── build/                     # Compiled files
│   ├── ELMS.jar              # Executable JAR
│   └── MANIFEST.MF           # JAR manifest
│
├── bin/                       # Compiled classes
│   ├── model/
│   ├── service/
│   ├── util/
│   └── main/
│
├── data/                      # Data storage
│   └── (created at runtime)
│
├── compile.sh                # Linux/Mac compilation script
├── compile.bat               # Windows compilation script
├── deploy.sh                 # Linux/Mac deployment script
├── deploy.bat                # Windows deployment script
├── install.sh                # Linux/Mac installation script
├── install.bat               # Windows installation script
└── .gitignore               # Git ignore rules
```

---

## Next Steps

After pushing to GitHub:

1. **Share the repository:** `https://github.com/YOUR_USERNAME/elms`
2. **Collaborate:** Invite team members
3. **Track issues:** Use GitHub Issues
4. **Enable discussions:** Allow collaboration
5. **Setup CI/CD:** Consider GitHub Actions
6. **Create releases:** Tag versions
7. **Setup GitHub Pages:** For documentation

---

## Useful GitHub Features

### Create Releases
```bash
git tag -a v1.0 -m "Initial release"
git push origin v1.0
```

### Create Branches for Features
```bash
git checkout -b web-integration
# ... make changes ...
git commit -m "Add web integration layer"
git push origin web-integration
# Create Pull Request on GitHub
```

### Sync Fork
```bash
git remote add upstream https://github.com/ORIGINAL_USERNAME/elms.git
git fetch upstream
git merge upstream/main
```

---

## Commands Summary

```bash
# Initial setup (one time)
cd "/Users/rithin/Desktop/E Learnig Management System"
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/YOUR_USERNAME/elms.git
git branch -M main
git push -u origin main

# Regular updates
git add .
git commit -m "Update message"
git push origin main
```

---

## Support Resources

- **Git Guide:** https://git-scm.com/doc
- **GitHub Docs:** https://docs.github.com
- **GitHub CLI:** https://cli.github.com/
- **SSH Setup:** https://docs.github.com/en/authentication/connecting-to-github-with-ssh

---

**Status:** Ready to push | **Date:** Jan 2026
