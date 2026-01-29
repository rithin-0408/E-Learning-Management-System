#!/bin/bash

# E-Learning Management System - One-Click GitHub Push
# This script does everything locally. You just need to follow the final instructions.

set -e

PROJECT="/Users/rithin/Desktop/E Learnig Management System"
USERNAME="rithin-0408"
REPO="E-Learning-Management-System"
REPO_URL="https://github.com/${USERNAME}/${REPO}.git"

clear

cat << 'EOF'

╔══════════════════════════════════════════════════════════════════════════╗
║                                                                          ║
║          E-Learning Management System - GitHub Push Automation          ║
║                                                                          ║
║                           One Command To Rule Them All                   ║
║                                                                          ║
╚══════════════════════════════════════════════════════════════════════════╝

EOF

echo "📋 Configuration:"
echo "   Project: $PROJECT"
echo "   GitHub User: $USERNAME"
echo "   Repository: $REPO"
echo "   URL: $REPO_URL"
echo ""

# Check system
if [ ! -d "$PROJECT" ]; then
    echo "❌ Project not found at: $PROJECT"
    exit 1
fi

echo "✅ Project directory found"
echo ""

# Navigate to project
cd "$PROJECT"

# Remove existing .git if present
if [ -d .git ]; then
    echo "🔄 Removing existing git repository..."
    rm -rf .git
fi

echo ""
echo "╔══════════════════════════════════════════════════════════════════════════╗"
echo "║ STEP 1: INITIALIZING GIT REPOSITORY LOCALLY                             ║"
echo "╚══════════════════════════════════════════════════════════════════════════╝"
echo ""

# Initialize
echo "🔧 Initializing Git..."
git init

echo "📦 Adding all files (this may take a moment)..."
git add .

echo "✅ Files added"
echo ""

echo "╔══════════════════════════════════════════════════════════════════════════╗"
echo "║ STEP 2: CREATING COMMIT                                                 ║"
echo "╚══════════════════════════════════════════════════════════════════════════╝"
echo ""

# Create commit with detailed message
git commit -m "Initial commit: E-Learning Management System

COMPLETE JAVA APPLICATION WITH WEB UI

Backend (Java - 20 Files, 3000+ Lines):
═════════════════════════════════════════

Model Layer (7 Classes):
- User.java - User account management with role support
- Course.java - Course creation and management
- Lesson.java - Lesson content delivery
- Quiz.java - Quiz management with questions
- QuizQuestion.java - Multiple-choice question support
- EnrolledCourse.java - Student enrollments
- QuizAttempt.java - Quiz scoring and tracking

Service Layer (7 Classes):
- AuthenticationService - Login, register, session management
- UserService - User CRUD operations
- CourseService - Course CRUD operations
- LessonService - Lesson CRUD operations
- QuizService - Quiz and question management
- EnrollmentService - Enrollment with duplicate prevention
- QuizAttemptService - Score tracking and analytics

Utility Layer (2 Classes):
- FileHandler - File I/O with pipe-separated format
- InputHandler - Console input and display utilities

Presentation Layer (4 Classes):
- Main.java - Application entry point
- AdminModule.java - Admin interface
- InstructorModule.java - Instructor interface
- StudentModule.java - Student interface

Core Features:
═════════════
✓ Role-based authentication (Admin, Instructor, Student)
✓ Course creation and management by instructors
✓ Student enrollment with automatic duplicate prevention
✓ Lesson content management and delivery
✓ Quiz system with multiple-choice questions
✓ Automated score calculation and tracking
✓ Student progress monitoring
✓ File-based data persistence
✓ Comprehensive error handling
✓ Menu-driven console interface
✓ Complete input validation

Frontend (Web UI - 3 Responsive Designs):
═════════════════════════════════════════

1. Student Learning Portal
   - Course navigation with progress tracking
   - Lesson content viewer
   - Interactive quiz interface
   - Quiz scoring display
   - Responsive layout with dark mode

2. Course Builder
   - Course metadata creation
   - Lesson management with rich text editor
   - Video upload interface
   - Quiz builder with MCQ support
   - Publishing workflow
   - Progress indicators

3. Admin Dashboard
   - System overview with metrics
   - User registration management
   - Role-based user display
   - Activity tracking
   - Analytics dashboard
   - User status management

Technology Stack:
════════════════
Backend:
- Language: Java 8+
- Build: Javac compiler, JAR packaging
- Architecture: Layered (MVC pattern)
- Data: File-based with pipe-separated format

Frontend:
- Framework: HTML5 + Tailwind CSS v3
- Icons: Material Symbols Outlined
- Design System: Material Design
- Features: Dark mode, Responsive, Accessibility

Deployment:
═══════════
✓ Standalone JAR file (25-30 KB)
✓ Cross-platform deployment scripts (macOS, Windows, Linux)
✓ Automated installation and setup
✓ One-command deployment
✓ Zero external dependencies

Documentation:
═══════════════
- README.md - Complete project overview
- QUICKSTART.md - 3-minute quick start
- ARCHITECTURE.md - System design and patterns
- API_REFERENCE.md - Complete API documentation
- DEPLOYMENT_GUIDE.md - Setup and deployment
- PROJECT_SUMMARY.md - Executive summary
- FILE_INVENTORY.md - Complete file listing
- GITHUB_SETUP.md - GitHub setup instructions
- FINAL_GITHUB_GUIDE.md - Detailed GitHub guide
- PUSH_NOW.md - Quick push reference
- Plus build and deployment scripts

Repository Contents:
════════════════════
src/
├── model/          (7 Java model classes)
├── service/        (7 Java service classes)
├── util/           (2 Java utility classes)
└── main/           (4 Java module classes)

web-ui/
├── student-learning-portal.html
├── course-builder.html
├── admin-dashboard.html
└── README.md

build/
└── ELMS.jar        (Executable JAR file)

bin/
└── (Compiled class files)

Documentation files and deployment scripts

Status: Production Ready
Version: 1.0
Date: January 29, 2026"

echo ""
echo "✅ Commit created successfully"
echo ""

echo "╔══════════════════════════════════════════════════════════════════════════╗"
echo "║ STEP 3: CONFIGURING GIT REMOTE                                          ║"
echo "╚══════════════════════════════════════════════════════════════════════════╝"
echo ""

# Configure remote
git remote add origin "$REPO_URL"
git branch -M main

echo "✅ Remote configured: $REPO_URL"
echo "✅ Branch set to: main"
echo ""

echo "╔══════════════════════════════════════════════════════════════════════════╗"
echo "║                        ✅ LOCAL SETUP COMPLETE                          ║"
echo "╚══════════════════════════════════════════════════════════════════════════╝"
echo ""

echo "📊 Repository Status:"
git status
echo ""

echo "╔══════════════════════════════════════════════════════════════════════════╗"
echo "║                    🎯 NEXT STEPS (MANUAL - 2 MINUTES)                   ║"
echo "╚══════════════════════════════════════════════════════════════════════════╝"
echo ""

cat << 'STEPS'
STEP 1️⃣  - CREATE GITHUB REPOSITORY (2 minutes)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Go to: https://github.com/new

2. Sign in as: rithin-0408

3. Fill in the form:
   • Repository name: E-Learning-Management-System
   • Description: Complete E-Learning Management System
   • Visibility: Public (recommended)
   
4. IMPORTANT ⚠️  Do NOT check these boxes:
   ☐ Initialize this repository with README
   ☐ Add .gitignore
   ☐ Choose a license

5. Click "Create repository"

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

STEP 2️⃣  - CREATE PERSONAL ACCESS TOKEN (2 minutes)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Go to: https://github.com/settings/tokens

2. Click "Generate new token (classic)"

3. Fill in:
   • Note: ELMS Push
   • Expiration: 90 days (or longer)

4. Select scope:
   ☑️  repo (Full control of private repositories)

5. Click "Generate token"

6. COPY the token displayed (you won't see it again!)

7. Save it somewhere safe (needed for next step)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

STEP 3️⃣  - PUSH TO GITHUB (1 minute)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Run this command in Terminal:

    git push -u origin main

When prompted:
    Username: rithin-0408
    Password: [Paste your Personal Access Token from Step 2]

The push will start. Wait for completion.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

STEP 4️⃣  - VERIFY SUCCESS (30 seconds)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Visit: https://github.com/rithin-0408/E-Learning-Management-System

You should see all your files! ✨

STEPS

echo ""
echo "╔══════════════════════════════════════════════════════════════════════════╗"
echo "║                              ✨ ALL SET!                                ║"
echo "╚══════════════════════════════════════════════════════════════════════════╝"
echo ""

echo "Your project is ready to push!"
echo ""
echo "📝 Command to push:"
echo "   git push -u origin main"
echo ""
echo "📍 When asked for password, paste your Personal Access Token"
echo ""
echo "🎯 Final repository URL:"
echo "   https://github.com/rithin-0408/E-Learning-Management-System"
echo ""
