<<<<<<< HEAD
# smart_parking

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
=======
# Smart Parking App

A Flutter-based smart parking application designed to simplify parking space monitoring and management through a user-friendly interface.

## Overview

Smart Parking is a mobile application concept that aims to make parking management more accessible and efficient. Users can explore parking facilities and view parking space availability, while parking administrators can manage their assigned parking facilities.

The project is developed with Flutter and Dart, with a focus on clean UI design, role-based access, and maintainable application structure.

## Features

### User Features
- User registration and login.
- Account creation with different email addresses.
- View available parking facilities.
- Monitor occupied and available parking spaces.
- View parking lot details.

### Administrator Features
- Dedicated administrator accounts for parking facilities.
- Manage assigned parking facilities.
- Add and remove parking spaces.
- Update parking space availability.
- Edit parking facility information.

## User Roles

| Role | Permissions |
|---|---|
| Standard User | View parking facilities and parking space availability. |
| Administrator | Manage assigned parking facility and parking spaces. |

Each administrator is associated with a specific parking facility. Standard users have read-only access to parking information.

## Tech Stack

- **Framework:** Flutter
- **Programming Language:** Dart
- **UI:** Material Design
- **Testing:** Flutter Widget Tests
- **Development Environment:** Visual Studio Code

## Project Structure

```text
smart-parking-app/
├── android/
├── ios/
├── linux/
├── macos/
├── web/
├── windows/
├── lib/
│   └── main.dart
├── test/
│   └── widget_test.dart
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
└── README.md
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Visual Studio Code or Android Studio
- An Android emulator, physical device, or web browser

### Installation

1. Clone the repository:

```bash
git clone https://github.com/sultankosmen/smart-parking-app.git
```

2. Navigate to the project directory:

```bash
cd smart-parking-app
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

To run the application in Chrome:

```bash
flutter run -d chrome
```

## Testing

Run static code analysis:

```bash
flutter analyze
```

Run widget tests:

```bash
flutter test
```

## Current Development Status

The project is currently in its initial development stage.

- [x] Flutter application setup
- [x] User interface development
- [x] User and administrator role concept
- [x] Parking facility listing
- [x] Parking space status management
- [x] Basic widget testing
- [ ] ASP.NET Core Web API integration
- [ ] SQL Server database integration
- [ ] Persistent user authentication
- [ ] Real-time parking space updates

## Future Improvements

- Backend development with ASP.NET Core Web API.
- SQL Server database integration.
- Secure authentication and authorization.
- Real-time parking availability updates.
- Improved parking facility management.
- Interactive map integration.

## Important Note

This project is currently a frontend prototype. User accounts and parking data are managed locally in memory. Backend integration and persistent database storage are planned for future development.

## Author

**Sultan Köşmen**

Computer Engineer

[GitHub Profile](https://github.com/sultankosmen)

---

*Developed as a Smart Parking application project.*
>>>>>>> 8353641dd6dcd2a5723bc9af2cdf054b0af4f38e
