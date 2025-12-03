# Bravoo Test App

A modern Flutter application featuring secure user authentication using Supabase, designed for cross-platform deployment including web, mobile, and desktop.

## Live Demo

Experience the app live at: [https://illustrious-cajeta-5340c6.netlify.app/](https://illustrious-cajeta-5340c6.netlify.app/)

## Features

- **User Authentication**: Secure signup and login with email and password
- **Email Verification**: OTP-based email verification for account security
- **Google OAuth**: Seamless sign-in with Google accounts
- **Responsive Design**: Optimized for mobile, tablet, and desktop screens
- **Cross-Platform**: Runs on Android, iOS, Web, Windows, macOS, and Linux
- **Modern UI**: Clean, Material Design 3 interface with custom fonts
- **State Management**: Efficient state handling with Flutter Hooks
- **Routing**: Declarative navigation using Go Router

## Tech Stack

- **Framework**: Flutter (Dart)
- **Backend**: Supabase (Authentication, Database)
- **Navigation**: Go Router
- **State Management**: Flutter Hooks
- **UI Components**: Material Design 3, Google Fonts
- **Responsive**: Responsive Framework
- **Deployment**: Netlify (Web), Vercel (Web), Firebase (Mobile)

## Getting Started

### Prerequisites

- Flutter SDK (^3.10.1)
- Dart SDK (^3.10.1)
- Supabase account and project

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/gregory656/FlutterMatrix-Framework.git
   cd FlutterMatrix-Framework
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Supabase**
   - Create a new project on [Supabase](https://supabase.com)
   - Update the Supabase URL and anon key in `lib/main.dart`:
     ```dart
     await Supabase.initialize(
       url: 'YOUR_SUPABASE_URL',
       anonKey: 'YOUR_SUPABASE_ANON_KEY',
     );
     ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Web Deployment

For web deployment on Netlify:

1. Build the web version:
   ```bash
   flutter build web --base-href /
   ```

2. Deploy the `build/web` directory to Netlify.

The `_redirects` file in `web/` ensures proper client-side routing.

## Usage

### Authentication Flow

1. **Splash Screen**: Initial loading screen
2. **Login/Signup**: Choose to sign in or create an account
3. **Email Verification**: Verify your email with OTP
4. **Home Screen**: Access the main app features

### User Actions

- **Sign Up**: Create a new account with email and password
- **Sign In**: Log in with existing credentials
- **Google Sign In**: Authenticate using Google OAuth
- **Sign Out**: Log out from the app

## Project Structure

```
lib/
├── main.dart              # App entry point and Supabase initialization
├── router.dart            # App routing configuration
├── screens/               # UI screens
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── verify_email_screen.dart
│   └── home_screen.dart
├── services/
│   └── auth_service.dart  # Authentication logic
└── widgets/               # Reusable UI components
    ├── custom_button.dart
    └── input_field.dart
```

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
