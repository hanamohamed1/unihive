# Firebase Setup Guide

## Firestore Security Rules

To fix the "Missing or insufficient permissions" error, you need to update the Firestore security rules in Firebase Console.

### Steps:
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project: `unihive-2c391`
3. Go to Firestore Database
4. Click on "Rules" tab
5. Replace the existing rules with the following:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Allow users to read and write their own document
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Allow authenticated users to read other collections
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

6. Click "Publish" to save the rules

### Alternative Rules (More Permissive for Development):
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if true;
    }
  }
}
```

⚠️ **Warning**: The alternative rules allow full access to anyone. Only use for development/testing.

## Current Issue
The app is trying to read user data from Firestore but getting permission denied. The updated code will:
1. Try to read existing user data
2. If user doesn't exist, create a new user document with default role 'Student'
3. Allow login to proceed

## Testing
After updating the rules, try logging in again. The app should now work properly. 