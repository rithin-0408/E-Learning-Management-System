# E-Learning Management System (ELMS)

## Overview
A complete Java-based console application for managing online learning activities. This system allows students to enroll in courses, access learning materials, attempt quizzes, and view scores. Instructors can create and manage courses, add lessons, and create quizzes. Administrators can manage users and courses.

## Project Structure

```
E Learnig Management System/
├── src/
│   ├── model/
│   │   ├── User.java
│   │   ├── Course.java
│   │   ├── Lesson.java
│   │   ├── Quiz.java
│   │   ├── QuizQuestion.java
│   │   ├── EnrolledCourse.java
│   │   └── QuizAttempt.java
│   ├── service/
│   │   ├── AuthenticationService.java
│   │   ├── UserService.java
│   │   ├── CourseService.java
│   │   ├── LessonService.java
│   │   ├── QuizService.java
│   │   ├── EnrollmentService.java
│   │   └── QuizAttemptService.java
│   ├── util/
│   │   ├── FileHandler.java
│   │   └── InputHandler.java
│   └── main/
│       ├── Main.java
│       ├── AdminModule.java
│       ├── InstructorModule.java
│       └── StudentModule.java
├── data/
│   ├── users.txt
│   ├── courses.txt
│   ├── lessons.txt
│   ├── quizzes.txt
│   ├── quiz_questions.txt
│   ├── enrollments.txt
│   └── quiz_attempts.txt
└── README.md
```

## Features

### User Authentication Module
- **Register**: Users can register as Student, Instructor, or Admin
- **Login**: Secure login with username and password
- **User Management**: Store and manage user data

### Admin Module
- View all users
- Add new instructors
- Remove users
- View all courses
- Delete courses
- View system statistics

### Instructor Module
- Create new courses
- Add lessons (text-based) to courses
- Create quizzes with MCQ questions
- View created quizzes and courses
- View quiz results

### Student Module
- View available courses
- Enroll in courses (prevent duplicates)
- View enrolled courses
- View and read lessons
- Attempt quizzes (MCQ type)
- View quiz scores and performance

## System Requirements

### Hardware
- Processor: Intel i3 or above
- RAM: Minimum 2 GB
- Hard Disk: 100 MB free space

### Software
- Operating System: Windows / Linux / macOS
- Java Development Kit (JDK): Version 8 or above
- IDE/Editor: VS Code / IntelliJ IDEA / Eclipse
- Terminal/Command Prompt

## Installation & Setup

### Step 1: Install Java JDK

**macOS:**
```bash
brew install openjdk@11
# Or download from https://www.oracle.com/java/technologies/downloads/
```

**Windows:**
- Download JDK from [Oracle Java Downloads](https://www.oracle.com/java/technologies/downloads/)
- Run the installer and follow the setup wizard

**Linux:**
```bash
sudo apt-get update
sudo apt-get install openjdk-11-jdk
```

### Step 2: Verify Java Installation
```bash
java -version
javac -version
```

Both commands should show version information.

### Step 3: Project Setup

1. Navigate to the project folder:
```bash
cd "E Learnig Management System"
```

2. Verify the folder structure exists:
```bash
ls -la  # macOS/Linux
dir     # Windows
```

## Compilation Instructions

### Method 1: Using Terminal (Recommended)

**Step 1: Open Terminal in the project directory**

**Step 2: Compile all Java files**
```bash
javac -d bin src/model/*.java src/service/*.java src/util/*.java src/main/*.java
```

**Step 3: Create bin directory if it doesn't exist**
```bash
mkdir -p bin  # macOS/Linux
mkdir bin     # Windows (if needed)
```

### Method 2: Using VS Code

1. **Install VS Code Extensions:**
   - Install "Extension Pack for Java" by Microsoft
   - Install "Code Runner" by Jun Han

2. **Configure VS Code for Java:**
   - Open Settings (Cmd+, or Ctrl+,)
   - Search for "Java"
   - Configure Java version and compiler settings

3. **Compile in VS Code:**
   - Right-click on `Main.java` → "Compile Project"
   - Or use Command Palette (Cmd+Shift+P / Ctrl+Shift+P) → "Java: Build Project"

## Running the Application

### Method 1: Using Terminal

**Step 1: Navigate to project directory**
```bash
cd "E Learnig Management System"
```

**Step 2: Run the main application**
```bash
java -cp bin main.Main
```

**OR compile and run in one command:**
```bash
# Compile
javac -d bin src/model/*.java src/service/*.java src/util/*.java src/main/*.java

# Run
java -cp bin main.Main
```

### Method 2: Using VS Code

1. **Open Main.java** in VS Code
2. **Right-click** on the editor → "Run Code"
3. **Or use keyboard shortcut:** Ctrl+Alt+N
4. Output will appear in the Output panel

### Method 3: Using Command Line (Quick Start)

**macOS/Linux:**
```bash
cd "E Learnig Management System"
javac -d bin src/model/*.java src/service/*.java src/util/*.java src/main/*.java && java -cp bin main.Main
```

**Windows (Command Prompt):**
```cmd
cd "E Learnig Management System"
javac -d bin src\model\*.java src\service\*.java src\util\*.java src\main\*.java && java -cp bin main.Main
```

## Usage Guide

### Initial Setup (First Time)

1. **Register as Admin:**
   - Choose option 1 (Register)
   - Select role: 3 (Admin)
   - Create admin credentials

2. **Add Instructors:**
   - Login with admin credentials
   - Select "Add New Instructor"
   - Create instructor accounts

3. **Register as Student:**
   - Choose option 1 (Register)
   - Select role: 1 (Student)
   - Create student credentials

### Admin Workflow

```
Login → Admin Dashboard
├─ View All Users
├─ Add New Instructor
├─ Remove User
├─ View All Courses
├─ Delete Course
├─ View System Statistics
└─ Logout
```

### Instructor Workflow

```
Login → Instructor Dashboard
├─ Create New Course
├─ View My Courses
├─ Add Lesson to Course
├─ Create Quiz
│  └─ Add Multiple Choice Questions
├─ View My Quizzes
├─ View Quiz Results
└─ Logout
```

### Student Workflow

```
Login → Student Dashboard
├─ View Available Courses
├─ Enroll in Course
├─ View Enrolled Courses
├─ View Lessons
├─ Attempt Quiz
├─ View Quiz Scores
└─ Logout
```

## Data Persistence

All data is stored in flat text files in the `data/` directory:

| File | Purpose |
|------|---------|
| users.txt | User accounts and credentials |
| courses.txt | Course information |
| lessons.txt | Lesson content |
| quizzes.txt | Quiz metadata |
| quiz_questions.txt | Quiz questions and options |
| enrollments.txt | Student course enrollments |
| quiz_attempts.txt | Student quiz results |

**Note:** Files use pipe-separated format (|) for easy parsing.

## Troubleshooting

### Issue: "javac: command not found"
**Solution:**
- Verify Java installation: `java -version`
- Add Java to PATH environment variable
- Restart terminal after installing Java

### Issue: "class not found" error
**Solution:**
- Ensure all files are compiled with correct directory structure
- Check that bin directory exists
- Use correct package names in imports

### Issue: "Permission denied" on macOS/Linux
**Solution:**
```bash
chmod +x script.sh  # If using shell script
```

### Issue: Data files not being created
**Solution:**
- Check `data/` directory exists
- Ensure write permissions in the directory
- Check available disk space

## Sample Test Data

### Pre-created Admin Account (After First Run)
- Username: `admin`
- Password: `admin123`
- Role: Admin

### Test Student Account
- Username: `student1`
- Password: `pass123`
- Role: Student

### Test Instructor Account
- Username: `instructor1`
- Password: `pass123`
- Role: Instructor

## Key Features Demonstration

### 1. Creating a Course (Instructor)
```
1. Login as Instructor
2. Select "Create New Course"
3. Enter course name and description
4. Course is created with unique ID
```

### 2. Enrolling in Course (Student)
```
1. Login as Student
2. Select "Enroll in Course"
3. Choose from available courses
4. Enrollment confirmed (duplicate prevention active)
```

### 3. Taking a Quiz (Student)
```
1. Select "Attempt Quiz"
2. Choose enrolled course
3. Select quiz
4. Answer MCQ questions
5. Score calculated and stored
```

## Code Architecture

### Design Patterns Used
- **MVC Pattern**: Model-View-Controller separation
- **Service Layer**: Business logic encapsulation
- **Singleton Pattern**: File handling utilities
- **Factory Pattern**: Object creation in services

### Class Responsibilities

**Model Classes:**
- Represent data entities
- Handle serialization to/from text format

**Service Classes:**
- Manage business logic
- Handle file I/O operations
- Provide CRUD operations

**Utility Classes:**
- File handling operations
- Input validation and display
- Helper functions

**Module Classes:**
- Menu-driven interfaces
- User interaction handling
- Role-specific workflows

## Performance Considerations

- Uses ArrayList for data storage (in-memory)
- File-based persistence for scalability
- Efficient search algorithms (linear search acceptable for academic project)
- Lazy loading of data as needed

## Security Notes

- Passwords stored in plain text (suitable for academic purposes only)
- For production: Use encryption, hashing, and secure authentication
- Add role-based access control (RBAC)
- Implement database instead of text files

## Future Enhancements

1. **GUI Implementation**: JavaFX or Swing
2. **Database Integration**: MySQL/PostgreSQL
3. **Web-based Version**: Spring Boot + Angular/React
4. **Advanced Features**:
   - Certificate generation
   - Video content support
   - Discussion forums
   - Assignment submissions
   - Grade calculation and reporting

## Credits

- Developed as an E-Learning Management System project
- Built with pure Java (JDK 8+)
- No external frameworks or libraries
- Suitable for academic submission

## License

This project is provided as-is for educational purposes.

## Support & Documentation

For issues or questions:
1. Check console error messages
2. Verify data file format
3. Ensure Java version compatibility
4. Check file permissions in data directory

## Version History

**Version 1.0 (Current)**
- Initial release
- Core functionality complete
- File-based persistence
- Menu-driven console interface

---

**Developed**: January 2026
**Language**: Java (JDK 8+)
**Type**: Console Application
**Status**: Ready for Use ✓
