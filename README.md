# Flutter AI Audio Monitor

A Flutter mobile application for detecting misleading business advertisements on Malaysian social media through AI-based audio content monitoring.

## Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Android Studio
- Dart SDK

### Installation

1. Clone this repository
2. Open the project in Android Studio
3. Run `flutter pub get` to install dependencies
4. Connect your Android device or start an emulator
5. Run the app using `flutter run`

## Project Structure

```
lib/
  ├── main.dart                 # Application entry point
  ├── constants/
  │   └── colors.dart          # Color theme constants
  ├── models/
  │   ├── analysis_data.dart   # Data models
  │   └── history_item.dart
  ├── screens/
  │   ├── welcome_screen.dart
  │   ├── login_screen.dart
  │   ├── dashboard_screen.dart
  │   ├── upload_screen.dart
  │   ├── processing_screen.dart
  │   ├── result_screen.dart
  │   ├── history_screen.dart
  │   ├── profile_screen.dart
  │   ├── awareness_screen.dart
  │   └── error_screen.dart
  └── widgets/
      └── side_menu.dart
```

## Features

- Welcome screen with app introduction
- User authentication
- Audio file upload and analysis
- Real-time processing visualization
- Detailed analysis results
- History tracking
- User profile with statistics
- Educational awareness content
- Error handling

## Color Scheme

- Dark Navy Blue: #0A1F44
- Cyber Blue: #1F6AE1
- Teal Blue: #2EC4B6
- Light Gray: #F4F6F8
- Dark Gray: #2E2E2E
- Green: #2ECC71 (Safe/Legit)
- Orange: #F39C12 (Warning/Misleading)
- Red: #E74C3C (High Risk)