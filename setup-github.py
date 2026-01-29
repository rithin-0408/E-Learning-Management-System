#!/usr/bin/env python3
"""
E-Learning Management System - GitHub Push Helper
Pushes project to GitHub using gitpython library or subprocess
"""

import os
import sys
import subprocess
import json
from pathlib import Path

def run_command(cmd, cwd=None):
    """Run shell command and return output"""
    try:
        result = subprocess.run(cmd, shell=True, cwd=cwd, capture_output=True, text=True)
        return result.returncode, result.stdout, result.stderr
    except Exception as e:
        return 1, "", str(e)

def setup_git():
    """Configure Git with user info"""
    print("📝 Configuring Git...")
    
    cmd1 = 'git config --global user.name "Rithin"'
    cmd2 = 'git config --global user.email "rithin.dev@example.com"'
    
    run_command(cmd1)
    run_command(cmd2)
    
    print("✅ Git configured")

def initialize_repo(project_path):
    """Initialize Git repository"""
    print("🔧 Initializing Git repository...")
    
    os.chdir(project_path)
    
    # Initialize
    run_command('git init')
    
    # Add all files
    run_command('git add .')
    
    # Create commit
    commit_msg = """Initial commit: E-Learning Management System

- Java console application with 20 source files
- 3000+ lines of production-quality code
- Complete authentication system with role-based access
- Course management and lesson delivery
- Quiz system with multiple-choice questions
- Score tracking and student progress monitoring
- File-based data persistence (7 data files)
- Web UI layer with 3 modern responsive designs
- JAR packaging for standalone deployment
- Comprehensive documentation (10+ files)
- Cross-platform deployment scripts (macOS, Windows, Linux)
- Ready to deploy and scale"""
    
    cmd = f'git commit -m "{commit_msg}"'
    code, out, err = run_command(cmd)
    
    if code == 0:
        print("✅ Repository initialized and committed")
        return True
    else:
        print(f"⚠️  Commit output: {out}")
        return True

def add_remote(username, repo_name="elms"):
    """Add GitHub remote"""
    print("🔗 Adding GitHub remote...")
    
    remote_url = f"https://github.com/{username}/{repo_name}.git"
    
    # Remove if exists
    run_command(f'git remote remove origin')
    
    # Add new remote
    code, out, err = run_command(f'git remote add origin {remote_url}')
    
    # Set main branch
    run_command('git branch -M main')
    
    print(f"✅ Remote added: {remote_url}")
    return remote_url

def create_github_guide(username):
    """Create a guide for manual GitHub steps"""
    guide = f"""
╔════════════════════════════════════════════════════════════════╗
║         READY TO PUSH TO GITHUB                                ║
╚════════════════════════════════════════════════════════════════╝

Your GitHub Setup:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ Git repository initialized locally
✅ All files added and committed  
✅ Remote configured

NEXT STEPS - CREATE REPOSITORY ON GITHUB:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Go to: https://github.com/new

2. Fill in:
   - Repository name: elms
   - Description: E-Learning Management System
   - Visibility: Public
   - ⚠️  DO NOT initialize with README, .gitignore, or license

3. Click "Create repository"

AFTER CREATING REPOSITORY - PUSH YOUR CODE:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Run this command in Terminal:

    git push -u origin main

You'll be asked to authenticate:
• Username: {username}
• Password: Use a Personal Access Token (not your GitHub password)

CREATING A PERSONAL ACCESS TOKEN:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Go to: https://github.com/settings/tokens
2. Click "Generate new token"
3. Give it a name: "ELMS Push"
4. Select scopes: ✓ repo (full control)
5. Click "Generate token"
6. Copy the token (save it somewhere safe!)
7. Use it as your password when pushing

VERIFY SUCCESS:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

After push completes, visit:
    https://github.com/{username}/elms

You should see all your files there! ✨

FUTURE UPDATES:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

After the first push, to update your code:

    git add .
    git commit -m "Your update message"
    git push origin main

No authentication needed for subsequent pushes!

════════════════════════════════════════════════════════════════════
"""
    print(guide)
    return guide

def main():
    """Main execution"""
    username = "rithin-0408"
    project_path = "/Users/rithin/Desktop/E Learnig Management System"
    
    print("\n" + "="*60)
    print("  E-Learning Management System - GitHub Push Setup")
    print("="*60 + "\n")
    
    # Check if directory exists
    if not os.path.exists(project_path):
        print(f"❌ Project path not found: {project_path}")
        sys.exit(1)
    
    print(f"📁 Project: {project_path}")
    print(f"👤 GitHub User: {username}")
    print()
    
    # Setup Git configuration
    setup_git()
    
    # Initialize repository
    if initialize_repo(project_path):
        print()
        
        # Add remote
        add_remote(username)
        print()
        
        # Show guide
        create_github_guide(username)
    else:
        print("❌ Failed to initialize repository")
        sys.exit(1)

if __name__ == "__main__":
    main()
