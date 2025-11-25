# Doctor Appointment App 🏥

A modern, feature-rich Flutter application for booking doctor appointments with Firebase backend integration. Built with clean architecture, Riverpod state management, and beautiful UI/UX.

## ✨ Features

### Authentication
- **Email/Password Authentication** - Secure login and signup
- **User Profile Management** - Create and update user profiles
- **Persistent Sessions** - Stay logged in across app restarts

### Doctor Discovery
- **Browse Doctors** - View comprehensive list of available doctors
- **Specialty Filtering** - Filter doctors by medical specialty
- **Doctor Profiles** - Detailed information including experience, ratings, qualifications
- **Search Functionality** - Easy doctor search (UI ready)

### Appointment Booking
- **Date Selection** - Pick appointment dates with date picker
- **Time Slot Selection** - Choose from available time slots
- **Real-time Availability** - Check doctor availability
- **Appointment History** - View all past and upcoming appointments
- **Appointment Management** - Cancel appointments with confirmation

### User Profile
- **Profile Settings** - Update name, phone, and other details
- **My Appointments** - View all booked appointments
- **Help & Support** - Access support resources
- **Logout** - Secure logout with confirmation

### Modern UI/UX
- **Gradient Designs** - Beautiful purple/blue gradients throughout
- **Google Fonts** - Professional Inter font family
- **Smooth Animations** - Engaging transitions and micro-interactions
- **Error Handling** - User-friendly error messages and loading states
- **Responsive Design** - Works on all screen sizes

## 🛠 Tech Stack

- **Framework**: Flutter 3.x
- **State Management**: Riverpod 2.x
- **Backend**: Firebase (Auth, Firestore)
- **UI**: Material Design 3 with custom theme
- **Fonts**: Google Fonts (Inter)
- **Date Formatting**: intl package

## 📋 Prerequisites

- Flutter SDK (3.0 or higher)
- Dart SDK (3.0 or higher)
- Firebase account
- Android Studio / VS Code
- iOS/Android Emulator or Physical Device

## 🚀 Getting Started

### 1. Clone the Repository

```bash
cd /path/to/your/projects
# The project is already created at:
# /Volumes/TRANSCEND/Coding/Portfolio/doctor_appointment_app
```

### 2. Install Dependencies

```bash
cd doctor_appointment_app
flutter pub get
```

### 3. Firebase Setup

**IMPORTANT**: You must set up Firebase before running the app. Follow these steps:

1. **Create a Firebase Project**
   - Go to [Firebase Console](https://console.firebase.google.com/)
   - Click "Add Project"
   - Follow the setup wizard

2. **Enable Authentication**
   - In Firebase Console, go to **Authentication**
   - Click "Get Started"
   - Enable **Email/Password** authentication

3. **Enable Cloud Firestore**
   - In Firebase Console, go to **Firestore Database**
   - Click "Create Database"
   - Start in **Test Mode** (change rules later for production)

4. **Add Firebase to Your Flutter App**

   **For Android:**
   - In Firebase Console, click "Add Android App"
   - Register your app with package name: `com.example.doctor_appointment_app`
   - Download `google-services.json`
   - Place it in: `android/app/google-services.json`

   **For iOS:**
   - In Firebase Console, click "Add iOS App"
   - Register your app with bundle ID: `com.example.doctorAppointmentApp`
   - Download `GoogleService-Info.plist`
   - Place it in: `ios/Runner/GoogleService-Info.plist`

5. **Configure Android**
   
   In `android/build.gradle`, ensure you have:
   ```gradle
   dependencies {
       classpath 'com.google.gms:google-services:4.3.15'
   }
   ```

   In `android/app/build.gradle`, add at the bottom:
   ```gradle
   apply plugin: 'com.google.gms.google-services'
   ```

📖 **For detailed Firebase setup instructions, see [FIREBASE_SETUP.md](FIREBASE_SETUP.md)**

### 4. Add Sample Doctor Data

To test the app, you need to add sample doctor data to Firestore:

1. Go to Firebase Console > Firestore Database
2. Create a collection called `doctors`
3. Add documents with the following structure:

```json
{
  "name": "Dr. Sarah Johnson",
  "specialty": "Cardiology",
  "experience": 12,
  "rating": 4.8,
  "imageUrl": "https://via.placeholder.com/300",
  "qualification": "MD, Cardiologist",
  "about": "Dr. Sarah Johnson is a board-certified cardiologist with over 12 years of experience in treating heart conditions.",
  "availableDays": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"],
  "availableTime": "9:00 AM - 5:00 PM",
  "consultationFee": 150
}
```

Add multiple doctors with different specialties:
- Cardiology
- Dermatology
- Neurology
- Orthopedics
- Pediatrics
- Psychiatry
- General

### 5. Run the App

```bash
flutter run
```

Or select your device in VS Code/Android Studio and press Run.

## 📱 App Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── doctor.dart
│   ├── appointment.dart
│   └── user_profile.dart
├── services/                 # Business logic
│   ├── auth_service.dart
│   ├── firestore_service.dart
│   └── appointment_service.dart
├── providers/                # Riverpod providers
│   ├── auth_provider.dart
│   └── appointment_provider.dart
├── screens/                  # UI screens
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── signup_screen.dart
│   ├── home/
│   │   ├── home_screen.dart
│   │   └── doctor_details_screen.dart
│   ├── profile/
│   │   ├── profile_screen.dart
│   │   ├── my_appointments_screen.dart
│   │   └── profile_settings_screen.dart
│   └── main_screen.dart
├── widgets/                  # Reusable widgets
│   ├── doctor_card.dart
│   ├── appointment_card.dart
│   └── custom_button.dart
└── utils/                    # Utilities
    ├── constants.dart
    └── theme.dart
```

## 🎨 Features Showcase

### Authentication Flow
- Gradient login screen with email/password
- Signup with name, email, phone, password
- Form validation and error handling
- Automatic profile creation in Firestore

### Home Screen
- Welcome header with user name
- Search bar (UI ready)
- Horizontal scrolling specialty filters
- Grid of doctor cards with ratings

### Doctor Details
- Hero image header
- Detailed doctor information
- Stats cards (specialty, experience)
- Available days and working hours
- Consultation fee display
- Date picker for appointments
- Time slot grid selection
- Book appointment button

### Profile
- User profile header with avatar
- Menu cards for navigation
- My Appointments list view
- Profile settings form
- Logout with confirmation

## 🔥 Firestore Collections

### users
```
users/{userId}
  - email: string
  - name: string
  - phone: string (optional)
  - photoUrl: string (optional)
  - createdAt: timestamp
```

### doctors
```
doctors/{doctorId}
  - name: string
  - specialty: string
  - experience: number
  - rating: number
  - imageUrl: string
  - qualification: string
  - about: string
  - availableDays: array
  - availableTime: string
  - consultationFee: number
```

### appointments
```
appointments/{appointmentId}
  - userId: string
  - doctorId: string
  - doctorName: string
  - doctorSpecialty: string
  - doctorImageUrl: string
  - appointmentDate: timestamp
  - appointmentTime: string
  - status: string (pending/confirmed/completed/cancelled)
  - notes: string (optional)
  - createdAt: timestamp
```

## 🎯 Usage

1. **Sign Up**: Create an account with email and password
2. **Browse Doctors**: View available doctors on the home screen
3. **Filter by Specialty**: Tap specialty chips to filter doctors
4. **View Doctor Details**: Tap on any doctor card
5. **Book Appointment**: Select date and time, then book
6. **Manage Appointments**: Go to Profile > My Appointments
7. **Update Profile**: Go to Profile > Profile Settings

## 🔐 Security Notes

- Current Firestore rules are in **test mode** for development
- For production, update Firestore security rules
- Example production rules:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    match /doctors/{doctorId} {
      allow read: if request.auth != null;
      allow write: if false; // Only admins should write
    }
    match /appointments/{appointmentId} {
      allow read, write: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
  }
}
```

## 🐛 Troubleshooting

### Firebase not initialized
- Ensure `google-services.json` (Android) or `GoogleService-Info.plist` (iOS) are in the correct locations
- Run `flutter clean` and `flutter pub get`

### No doctors showing
- Add sample doctor data to Firestore as described above
- Check Firestore rules allow read access

### Build errors
- Run `flutter clean`
- Delete `pubspec.lock`
- Run `flutter pub get`
- Rebuild the app

## 📄 License

This project is created for educational and portfolio purposes.

## 👨‍💻 Developer

Built with ❤️ using Flutter and Firebase

---

**Happy Coding!** 🚀
# doctorsappointmentapp
