# Firebase Setup Guide

This guide will walk you through setting up Firebase for the Doctor Appointment app.

## Step 1: Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **"Add project"** or **"Create a project"**
3. Enter a project name (e.g., "Doctor Appointment App")
4. (Optional) Enable Google Analytics
5. Click **"Create project"**

## Step 2: Enable Authentication

1. In your Firebase project, click **"Authentication"** in the left sidebar
2. Click **"Get started"**
3. Go to the **"Sign-in method"** tab
4. Click on **"Email/Password"**
5. Toggle **"Enable"** switch
6. Click **"Save"**

## Step 3: Enable Cloud Firestore

1. In your Firebase project, click **"Firestore Database"** in the left sidebar
2. Click **"Create database"**
3. Select **"Start in test mode"** (for development)
   - **Note**: Test mode allows all read/write access. Change to production mode before deploying.
4. Choose a Firestore location (select closest to your users)
5. Click **"Enable"**

## Step 4: Register Your Flutter App

### For Android

1. In Firebase Console, click the **Android icon** to add an Android app
2. Enter the Android package name: `com.example.doctor_appointment_app`
   - You can find this in `android/app/build.gradle` under `applicationId`
3. (Optional) Enter app nickname
4. (Optional) Enter SHA-1 certificate (not required for basic features)
5. Click **"Register app"**
6. Download the `google-services.json` file
7. Move `google-services.json` to your Flutter project:
   ```
   android/app/google-services.json
   ```

### For iOS

1. In Firebase Console, click the **iOS icon** to add an iOS app
2. Enter the iOS bundle ID: `com.example.doctorAppointmentApp`
   - You can find this in Xcode or `ios/Runner/Info.plist`
3. (Optional) Enter app nickname
4. (Optional) Enter App Store ID
5. Click **"Register app"**
6. Download the `GoogleService-Info.plist` file
7. Move `GoogleService-Info.plist` to your Flutter project:
   ```
   ios/Runner/GoogleService-Info.plist
   ```
   - In Xcode, right-click on `Runner` folder and select "Add Files to Runner"
   - Select the downloaded `GoogleService-Info.plist` file

## Step 5: Configure Android Build Files

### 5.1 Project-level `build.gradle`

Open `android/build.gradle` and ensure you have:

```gradle
buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath 'com.android.tools.build:gradle:7.3.0'
        classpath 'com.google.gms:google-services:4.3.15'  // Add this line
        classpath "org.jetbrains.kotlin:kotlin-gradle-plugin:$kotlin_version"
    }
}
```

### 5.2 App-level `build.gradle`

Open `android/app/build.gradle` and add at the **bottom** of the file:

```gradle
apply plugin: 'com.google.gms.google-services'  // Add this line at the bottom
```

Also ensure your `compileSdkVersion` is at least 33:

```gradle
android {
    compileSdkVersion 33
    // ... rest of config
    
    defaultConfig {
        minSdkVersion 21  // Must be at least 21 for Firebase
        targetSdkVersion 33
        // ... rest of config
    }
}
```

## Step 6: Configure iOS (if targeting iOS)

1. Open `ios/Runner.xcworkspace` in Xcode (not the `.xcodeproj` file)
2. Ensure the `GoogleService-Info.plist` is in the Runner folder
3. In Xcode, select Runner in the project navigator
4. Select the Runner target
5. Go to the **Signing & Capabilities** tab
6. Select your development team

## Step 7: Initialize Firestore Collections

### Create the `doctors` collection

1. Go to Firebase Console > Firestore Database
2. Click **"Start collection"**
3. Collection ID: `doctors`
4. Add your first document with these fields:

| Field | Type | Value (Example) |
|-------|------|-----------------|
| name | string | Dr. Sarah Johnson |
| specialty | string | Cardiology |
| experience | number | 12 |
| rating | number | 4.8 |
| imageUrl | string | https://via.placeholder.com/300 |
| qualification | string | MD, Cardiologist |
| about | string | Dr. Sarah Johnson is a board-certified cardiologist with over 12 years of experience. |
| availableDays | array | ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"] |
| availableTime | string | 9:00 AM - 5:00 PM |
| consultationFee | number | 150 |

5. Click **"Save"**
6. Add more doctors with different specialties

### Sample Doctor Data

Here are some sample doctors you can add:

#### Dr. Sarah Johnson - Cardiology
```json
{
  "name": "Dr. Sarah Johnson",
  "specialty": "Cardiology",
  "experience": 12,
  "rating": 4.8,
  "imageUrl": "https://via.placeholder.com/300",
  "qualification": "MD, Cardiologist",
  "about": "Board-certified cardiologist with expertise in cardiovascular diseases.",
  "availableDays": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"],
  "availableTime": "9:00 AM - 5:00 PM",
  "consultationFee": 150
}
```

#### Dr. Michael Chen - Dermatology
```json
{
  "name": "Dr. Michael Chen",
  "specialty": "Dermatology",
  "experience": 8,
  "rating": 4.9,
  "imageUrl": "https://via.placeholder.com/300",
  "qualification": "MD, Dermatologist",
  "about": "Specializes in skin conditions and cosmetic dermatology.",
  "availableDays": ["Monday", "Wednesday", "Friday"],
  "availableTime": "10:00 AM - 6:00 PM",
  "consultationFee": 120
}
```

#### Dr. Emily Rodriguez - Pediatrics
```json
{
  "name": "Dr. Emily Rodriguez",
  "specialty": "Pediatrics",
  "experience": 15,
  "rating": 4.7,
  "imageUrl": "https://via.placeholder.com/300",
  "qualification": "MD, Pediatrician",
  "about": "Dedicated pediatrician with a passion for child healthcare.",
  "availableDays": ["Tuesday", "Thursday", "Saturday"],
  "availableTime": "8:00 AM - 4:00 PM",
  "consultationFee": 100
}
```

## Step 8: Set Up Firestore Security Rules (Development)

For development, use these test rules:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.time < timestamp.date(2025, 12, 31);
    }
  }
}
```

**⚠️ Warning**: These rules are for development only. Update them before going to production!

## Step 9: Test Your Setup

1. Run your Flutter app:
   ```bash
   flutter run
   ```

2. Try to sign up with a new account
3. Check Firebase Console > Authentication to see if the user was created
4. Check Firebase Console > Firestore to see if the user profile was created

## Troubleshooting

### Common Issues

#### 1. "FirebaseException: [core/no-app]"
- **Solution**: Ensure `Firebase.initializeApp()` is called in `main.dart`
- Verify `google-services.json` (Android) or `GoogleService-Info.plist` (iOS) is in the correct location

#### 2. "Unable to resolve dependency"
- **Solution**: Run `flutter clean` and `flutter pub get`

#### 3. "No doctors showing in the app"
- **Solution**: Add sample doctor data to Firestore as shown above
- Check Firestore rules allow read access

#### 4. iOS build fails
- **Solution**: 
  - Open `ios/Runner.xcworkspace` in Xcode
  - Select a development team in Signing & Capabilities
  - Ensure `GoogleService-Info.plist` is added to the project

#### 5. Android build fails with "google-services plugin"
- **Solution**: 
  - Verify `google-services.json` is in `android/app/`
  - Check that you added the Google Services plugin in build.gradle files

## Production Firestore Rules

Before deploying to production, update your Firestore rules:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can only read/write their own profile
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Anyone authenticated can read doctors
    // Only admins can write (you'll need to implement admin check)
    match /doctors/{doctorId} {
      allow read: if request.auth != null;
      allow write: if false; // Change this to admin check
    }
    
    // Users can only read/write their own appointments
    match /appointments/{appointmentId} {
      allow read, write: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
  }
}
```

## Next Steps

- Add more sample doctors with different specialties
- Test the appointment booking flow
- Customize the app with your branding
- Add more features like notifications, reviews, etc.

## Need Help?

- [Firebase Documentation](https://firebase.google.com/docs/flutter/setup)
- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Firestore Documentation](https://firebase.google.com/docs/firestore)

---

Happy coding! 🚀
