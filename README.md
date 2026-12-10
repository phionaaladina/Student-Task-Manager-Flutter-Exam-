# App name: Student Task Manager
# Student Task Manager App

## 1. App Name
**Student Task Manager App**

## 2. Short Description

The Student Task Manager App is a Flutter-based mobile application designed to help students organize their academic activities, manage assignments, monitor their progress, and keep track of their weekly class timetable.

The application provides a simple and user-friendly interface that allows students to add and manage academic tasks, track completed and pending assignments, view their academic progress, and manage their personal student profiles.

The main goal of the application is to improve students' time management, organization, and productivity by bringing essential academic management features into one application.

## 3. List of Features

The application includes the following features:

### A. Task Management
- Add new academic tasks.
- View a list of academic tasks.
- Mark tasks as completed or pending.
- Delete tasks that are no longer needed.
- Assign priorities to tasks (High, Medium, and Low).
- Display the total number of tasks.
- Display the number of completed tasks.

### B. Progress Tracking
- View the total number of tasks.
- View completed and pending tasks.
- Display overall progress as a percentage.
- View progress using a linear progress indicator.
- Display pending tasks according to their priority.
- Show encouraging messages based on the student's progress.

### C. Student Profile
- Display student information.
- View student name and identification number.
- Display course and year of study.
- View a student avatar.
- Edit student profile information.

### D. Weekly Timetable
- Display the student's weekly class timetable.
- Show course or subject names.
- Display the days scheduled for each class.
- Show class starting and ending times.

### E. User Interface
- Simple and user-friendly interface.
- Blue-themed application design.
- Bottom navigation bar for easy movement between pages.
- Organized sections for Tasks, Progress, Profile, and Timetable.

## 4. Technologies Used

- **Flutter:** Mobile application development framework.
- **Dart:** Programming language used to develop the application.
- **Material Design:** User interface components and styling.
- **Git and GitHub:** Version control and collaborative development.

## 5. How to Run the App

Follow the steps below to run the Student Task Manager App on your computer.

### Prerequisites

Before running the application, ensure that you have installed:

1. Flutter SDK.
2. Dart SDK (included with Flutter).
3. Android Studio or Visual Studio Code.
4. Android Emulator or a physical Android device.
5. Git.

### Step 1: Clone the Repository

Open your terminal or command prompt and run:

```bash
git clone YOUR_REPOSITORY_URL
```

Replace `YOUR_REPOSITORY_URL` with the actual GitHub repository link.

### Step 2: Navigate to the Project Folder

```bash
cd student_task_manager
```

### Step 3: Install Dependencies

Run the following command to download the required Flutter packages:

```bash
flutter pub get
```

### Step 4: Check Flutter Setup

Run:

```bash
flutter doctor
```

This checks whether Flutter and the required development tools are properly configured.

### Step 5: Connect a Device or Start an Emulator

Connect your Android phone using USB debugging or launch an Android emulator.

To check available devices, run:

```bash
flutter devices
```

### Step 6: Run the Application

Execute:

```bash
flutter run
```

Flutter will build and launch the Student Task Manager App on your selected device or emulator.

## 6. Group Contribution Table

The project was divided among four group members to ensure that each person contributed to a specific part of the application.

| Member |Github username| Role | Tasks and Responsibilities |
| **NABAKKA MARY (Leader)** |mugagga-com| Setup and Tasks Logic | Fork repository, add collaborators, create shared `Task` model (title, done, priority, dueDate), implement delete button, total and completed counters, and empty message. |

| **NAMUGWANYA RAHMAH**|RAHMAH099 | Progress Page | Create cards for total, completed and pending tasks; implement `LinearProgressIndicator`; add encouraging messages based on progress 

| **NATTABI JOANITAH**| nattabijoanitah| Profile Page | Display student name, ID, course and year using `Map<String, String>`; implement avatar and edit dialog. |

| **GUMOSHABE SANDRA**|gumosh1sandra | UI Theme, README and Testing | Implement `ThemeData`, fonts, application name and icon; capture screenshots; prepare README and contribution table; perform widget tests. |

## 7. Application Screenshots
![profile](screenshots/profilePage.png)
![progress](screenshots/progressPage.png)
![tasks](screenshots/tasksPage.png)

