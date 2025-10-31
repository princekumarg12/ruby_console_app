---

# 🎓 Student & Course Management Console App

A simple **Ruby console-driven application** to manage **students, courses, and enrollments**.
This project demonstrates Ruby fundamentals, object-oriented design, and console-based user interaction without a web interface.

---

## 🧩 Table of Contents

* [Overview](#overview)
* [Features](#features)
* [System Requirements](#system-requirements)
* [Installation](#installation)
* [How to Run](#how-to-run)
* [Usage Guide](#usage-guide)
* [Validations](#validations)
* [Code Structure](#code-structure)
* [Example Interaction](#example-interaction)
* [Author](#author)

---

## 📘 Overview

This Ruby console app allows users to:

* Manage **Students**
* Manage **Courses**
* Handle **Enrollments** between students and courses

All operations are performed through a **menu-driven console interface** (`console_app.rb`).

---

## ✨ Features

| Action | Description                   |
| ------ | ----------------------------- |
| 1      | Create a new Student          |
| 2      | List all Students             |
| 3      | Create a new Course           |
| 4      | List all Courses              |
| 5      | Enroll a Student in a Course  |
| 6      | List all Enrollments          |
| 7      | Find all Courses by a Student |
| 8      | Find all Students by a Course |
| 9      | Exit the Application          |

---

## 🧠 System Requirements

* **Ruby** 3.0+
* No external gems required (pure Ruby)

---

## ⚙️ Installation

1. **Clone this repository:**

   ```bash
   git clone https://github.com/your-username/student-course-management.git
   ```

2. **Navigate into the project folder:**

   ```bash
   cd student-course-management
   ```

3. **Ensure Ruby is installed:**

   ```bash
   ruby -v
   ```

---

## ▶️ How to Run

Run the main Ruby script from your console:

```bash
ruby console_app.rb
```

You’ll see an interactive menu where you can choose options by entering numbers.

---

## 🧑‍🏫 Usage Guide

Once the app starts, you’ll see:

```
Welcome to Student-Course Management
1. Create Student
2. List Students
3. Create Course
4. List Courses
5. Enroll Student in Course
6. List Enrollments
7. Find Courses by Student
8. Find Students by Course
9. Exit
Enter choice:
```

Type the number corresponding to your desired action and follow the prompts.

---

## Validations

| Entity         | Validation                                                                                      |
| -------------- | ----------------------------------------------------------------------------------------------- |
| **Student**    | - Name is required<br>- Email is required and must be unique<br>- Email must be in valid format |
| **Course**     | - Title is required<br>- Code is required and must be unique                                    |
| **Enrollment** | - Prevent duplicate enrollment (same student–course pair not allowed)                           |

---

## 📂 Code Structure

```
student-course-management/
│
├── student.rb         # Defines Student class
├── course.rb          # Defines Course class
├── enrollment.rb      # Defines Enrollment class
├── console_app.rb     # Main menu-driven console interface
└── README.md          # Project documentation
```

---

## 💬 Example Interaction

```
Welcome to Student-Course Management
1. Create Student
2. List Students
3. Create Course
4. List Courses
5. Enroll Student in Course
6. List Enrollments
7. Find Courses by Student
8. Find Students by Course
9. Exit
Enter choice: 1
Enter student name: John Doe
Enter student email: john@example.com
Student 'John Doe' created successfully!

Enter choice: 3
Enter course title: Introduction to Ruby
Enter course code: RUBY101
Course 'Introduction to Ruby' created successfully!

Enter choice: 5
Enter student email: john@example.com
Enter course code: RUBY101
John Doe enrolled in Introduction to Ruby!
```

---

## 👨‍💻 Author

**Prince Kumar**
📧 [princekumarg12@gmail.com](mailto:princekumarg12@gmail.com)
🌐 [github.com/princekumarg12](https://github.com/princekumarg12)

---