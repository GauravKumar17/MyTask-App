# MyTask - Task Management Application

MyTask is a modern Flutter-based task management application designed to help users organize their daily activities efficiently. The application focuses on a clean user interface and reliable local data persistence.

## Features

### Authentication and Session Management
- User Registration: Create a new account with a name, email, and password.
- Secure Login: Access the application using registered credentials.
- Persistent Session: The application remembers the login state, ensuring users remain logged in even after the app is closed.
- Logout: Securely end the session and return to the login screen.

### Task Management
- Create Tasks: Add new tasks using a modern bottom sheet interface.
- Track Progress: Toggle tasks as completed or pending with a simple checkbox.
- Delete Tasks: Remove tasks from the list when they are no longer needed.
- User-Specific Storage: Tasks are stored locally and filtered based on the logged-in user's email.

### Profile Management
- View Profile: See current account details including name and email.
- Edit Profile: Update your personal information and password directly within the app.

## Project Structure

The application consists of four primary screens:
1. Login Screen: Handles user authentication.
2. Signup Screen: Manages new user registration.
3. Home Screen: The main dashboard for managing tasks.
4. Profile Screen: Provides user settings and account management.

## Technical Stack

- Framework: Flutter
- Language: Dart
- Data Persistence: Shared Preferences
- Design System: Material 3

## Setup Instructions

1. Ensure you have the Flutter SDK installed on your machine.
2. Clone this repository to your local directory.
3. Navigate to the project root and run the command:
   flutter pub get
4. Connect an Android emulator or physical device.
5. Launch the application using:
   flutter run

## Implementation Details

The application uses a Service-oriented architecture:
- AuthService: Manages user credentials, registration, and session state.
- TaskService: Handles the logic for retrieving, adding, and modifying tasks.
- AuthWrapper: A widget that determines whether to show the Home screen or the Login screen based on the current authentication state.
