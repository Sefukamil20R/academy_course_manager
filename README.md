# Fayida Academy Learning Flow

A Flutter mobile application for Fayida Academy's course learning system, built as a 24-hour practical assessment.

## Project Overview

This app provides a structured learning flow with three screens:
1. **Course List Screen**: Displays available courses with progress indicators
2. **Course Detail Screen**: Shows course units and parts with expandable sections
3. **Part Detail Screen**: Allows users to complete learning parts and track progress

The app uses mock data and implements reactive progress updates when parts are completed.

## Features

- Clean, modern UI with Material 3 design
- Reactive state management with BLoC
- Progress tracking and updates
- Navigation between screens
- Local data persistence
- Light/Dark mode toggle
- Smooth animations and transitions

## State Management Approach

The app uses **BLoC (Business Logic Component)** for state management:
- `CourseBloc`: Manages course loading, progress updates, and completion logic
- Events: `LoadCoursesEvent`, `CompletePartEvent`
- States: `CourseInitial`, `CourseLoading`, `CourseLoaded`, `CourseError`
- Reactive updates ensure UI reflects changes immediately

## Folder Structure

```
lib/
├── core/
│   └── util/                 # Utility classes
├── data/
│   ├── models/               # Data models
│   ├── mock/                 # Mock data providers
│   └── repositories/         # Data repositories
├── domain/
│   ├── entities/             # Business entities
│   └── usecases/             # Business logic use cases
├── presentation/
│   ├── bloc/                 # BLoC classes
│   ├── screens/              # UI screens
│   │   ├── course_list/
│   │   ├── course_detail/
│   │   └── part_detail/
│   └── widgets/              # Reusable widgets
└── main.dart                 # App entry point
```

## Running the Application

### Prerequisites
- Flutter SDK (version 3.6.0 or higher)
- Dart SDK
- Android Studio or VS Code with Flutter extensions

### Steps
1. Clone the repository
2. Navigate to the project directory
3. Run `flutter pub get` to install dependencies
4. Run `flutter run` to start the app on a connected device or emulator

### Building APK
- For debug APK: `flutter build apk --debug`
- For release APK: `flutter build apk --release`

## Technical Details

- **Architecture**: Clean Architecture with 3 layers (Presentation, Domain, Data)
- **State Management**: Flutter BLoC
- **UI Framework**: Flutter with Material 3
- **Persistence**: SharedPreferences for local data storage
- **Navigation**: Named routes with Flutter Navigator
- **Animations**: Hero transitions, progress bar animations, fade effects


## Assessment Compliance

This project fulfills all requirements of the Fayida Academy Flutter assessment:
- ✅ Three required screens with specified functionality
- ✅ Mock data usage
- ✅ Reactive progress calculation and updates
- ✅ Clean code organization
- ✅ Professional UI design
- ✅ Functional completion logic
- ✅ Proper folder structure

Optional enhancements included:
- ✅ Local data persistence
- ✅ Light/Dark mode
- ✅ Basic animations

## Technologies Used

- Flutter
- Dart
- flutter_bloc for state management
- google_fonts for typography
- Material Design 3

## Mock Data

The app uses mock data for courses, units, and parts. No backend is required.
