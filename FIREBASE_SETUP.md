# Firebase Setup Guide for SkillenX

This guide will help you set up Firebase for your SkillenX application.

## 🚀 Quick Setup

### 1. Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project"
3. Enter project name: `skillenx-career-platform`
4. Enable Google Analytics (optional)
5. Click "Create project"

### 2. Enable Firestore Database

1. In your Firebase project, go to "Firestore Database"
2. Click "Create database"
3. Choose "Start in test mode" (for development)
4. Select a location (choose closest to your users)
5. Click "Done"

### 3. Get Firebase Configuration

1. Go to Project Settings (gear icon)
2. Scroll down to "Your apps"
3. Click "Web" icon (`</>`)
4. Register your app with a nickname: `skillenx-web`
5. Copy the Firebase configuration object

### 4. Set Environment Variables

1. Copy `env.example` to `.env.local`
2. Replace the placeholder values with your Firebase config:

```env
VITE_FIREBASE_API_KEY=your-actual-api-key
VITE_FIREBASE_AUTH_DOMAIN=your-project.firebaseapp.com
VITE_FIREBASE_PROJECT_ID=your-project-id
VITE_FIREBASE_STORAGE_BUCKET=your-project.appspot.com
VITE_FIREBASE_MESSAGING_SENDER_ID=123456789
VITE_FIREBASE_APP_ID=your-app-id
VITE_FIREBASE_MEASUREMENT_ID=your-measurement-id
```

### 5. Set Up Firestore Security Rules

In Firestore Database > Rules, replace the default rules with:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Allow read/write access to early access users
    match /earlyAccess/{document} {
      allow read, write: if true; // For development - restrict in production
    }
    
    // Allow read/write access to mock interviews
    match /mockInterviews/{document} {
      allow read, write: if true; // For development - restrict in production
    }
    
    // Allow read/write access to resume submissions
    match /resumeSubmissions/{document} {
      allow read, write: if true; // For development - restrict in production
    }
    
    // Allow read/write access to contact forms
    match /contactForms/{document} {
      allow read, write: if true; // For development - restrict in production
    }
    
    // Allow read/write access to newsletter
    match /newsletter/{document} {
      allow read, write: if true; // For development - restrict in production
    }
  }
}
```

## 📊 Database Collections

The application uses the following Firestore collections:

### `earlyAccess`
- Stores early access signups
- Fields: `name`, `email`, `interests`, `source`, `createdAt`, `updatedAt`

### `mockInterviews`
- Stores mock interview bookings
- Fields: `userId`, `userEmail`, `userName`, `preferredDate`, `preferredTime`, `timezone`, `experience`, `industry`, `position`, `company`, `notes`, `status`, `calendlyEventId`, `createdAt`, `updatedAt`

### `resumeSubmissions`
- Stores resume submission requests
- Fields: `userId`, `userEmail`, `userName`, `originalResumeUrl`, `tailoredResumeUrl`, `jobDescription`, `company`, `position`, `status`, `feedback`, `createdAt`, `updatedAt`

### `contactForms`
- Stores contact form submissions
- Fields: `name`, `email`, `subject`, `message`, `type`, `status`, `createdAt`, `updatedAt`

### `newsletter`
- Stores newsletter subscriptions
- Fields: `email`, `name`, `interests`, `status`, `subscribedAt`, `unsubscribedAt`

## 🔧 Development

### Testing the Setup

1. Start your development server: `npm run dev`
2. Go to the Early Access section
3. Fill out the form and submit
4. Check your Firestore database to see the data

### Available Hooks

- `useEarlyAccess()` - For early access signups
- `useMockInterviews()` - For mock interview bookings
- `useResumeSubmissions()` - For resume submissions
- `useContactForms()` - For contact form submissions
- `useNewsletter()` - For newsletter subscriptions

## 🚨 Production Considerations

### Security Rules
Update your Firestore security rules for production:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Only allow authenticated users to write
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

### Environment Variables
- Never commit `.env.local` to version control
- Use Firebase App Check for additional security
- Set up proper CORS policies

### Monitoring
- Enable Firebase Analytics
- Set up Firebase Performance Monitoring
- Configure Firebase Crashlytics

## 🆘 Troubleshooting

### Common Issues

1. **"Firebase: Error (auth/configuration-not-found)"**
   - Check your environment variables
   - Ensure `.env.local` is in the root directory

2. **"Permission denied"**
   - Check your Firestore security rules
   - Ensure you're in test mode for development

3. **"Network request failed"**
   - Check your internet connection
   - Verify Firebase project is active

### Getting Help

- [Firebase Documentation](https://firebase.google.com/docs)
- [Firestore Documentation](https://firebase.google.com/docs/firestore)
- [Firebase Support](https://firebase.google.com/support)

## 🎉 You're Ready!

Your Firebase setup is complete! The application will now store data in Firestore instead of using simulated API calls.
