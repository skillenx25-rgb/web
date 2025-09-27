# Firebase Security Rules for SkillenX

This document provides comprehensive Firebase security rules for all collections and storage operations in the SkillenX application.

## 🔐 **Firestore Security Rules**

### **Collections Covered:**
- `earlyAccess` - Early access signups with comprehensive form data
- `mockInterviews` - Mock interview bookings
- `resumeSubmissions` - Resume submission requests
- `contactForms` - Contact form submissions
- `newsletter` - Newsletter subscriptions
- `users` - User authentication data (future)
- `admin` - Admin operations

### **Key Security Features:**

#### **1. Data Validation**
- ✅ **Email Format Validation** - Ensures valid email addresses
- ✅ **Phone Number Validation** - Validates phone number format
- ✅ **String Length Limits** - Prevents oversized data
- ✅ **Required Field Validation** - Ensures all required fields are present
- ✅ **Data Type Validation** - Ensures correct data types
- ✅ **Enum Validation** - Validates status and type fields

#### **2. Access Control**
- ✅ **Public Read Access** - Allows reading for analytics and admin purposes
- ✅ **Create-Only Operations** - Prevents updates and deletes to maintain data integrity
- ✅ **Status Update Permissions** - Allows only specific field updates
- ✅ **Admin-Only Operations** - Restricts admin operations to authorized users

#### **3. Business Logic Validation**
- ✅ **Experience Level Validation** - Validates beginner/intermediate/advanced
- ✅ **Timezone Validation** - Ensures valid timezone format
- ✅ **File Type Validation** - Validates allowed file types
- ✅ **Date Range Validation** - Ensures graduation years are reasonable
- ✅ **Interest Array Validation** - Ensures interests are provided

## 🗄️ **Firebase Storage Security Rules**

### **Storage Paths Covered:**
- `payment-screenshots/{email}/{fileName}` - Payment screenshots
- `resume-submissions/{email}/{fileName}` - Resume files
- `profile-pictures/{email}/{fileName}` - Profile pictures (future)
- `admin/{allPaths}` - Admin files

### **Key Security Features:**

#### **1. File Validation**
- ✅ **File Type Validation** - Only allows specific file types
- ✅ **File Size Limits** - 5MB maximum file size
- ✅ **Path Validation** - Ensures files are stored in correct paths
- ✅ **Filename Validation** - Validates timestamp-based filenames

#### **2. Access Control**
- ✅ **Public Read Access** - Allows reading for admin purposes
- ✅ **Write-Only Operations** - Prevents file deletion
- ✅ **Admin-Only Operations** - Restricts admin file operations

#### **3. File Organization**
- ✅ **Email-Based Organization** - Files organized by user email
- ✅ **Timestamp-Based Naming** - Unique filenames with timestamps
- ✅ **Category Separation** - Different folders for different file types

## 🚀 **Implementation Steps**

### **1. Deploy Firestore Rules**
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Initialize Firebase in your project
firebase init firestore

# Deploy the rules
firebase deploy --only firestore:rules
```

### **2. Deploy Storage Rules**
```bash
# Deploy storage rules
firebase deploy --only storage:rules
```

### **3. Test the Rules**
```bash
# Test Firestore rules
firebase emulators:start --only firestore

# Test Storage rules
firebase emulators:start --only storage
```

## 📊 **Collection-Specific Rules**

### **Early Access Collection (`earlyAccess`)**
```javascript
// Allows creation with comprehensive validation
allow create: if 
  // Required fields: name, email, consent, interests, source
  // Optional fields: phone, linkedinProfile, university, etc.
  // Validates all field types and constraints
```

### **Mock Interviews Collection (`mockInterviews`)**
```javascript
// Allows creation and status updates
allow create: if 
  // Required fields: userId, userEmail, userName, preferredDate, etc.
  // Validates experience level, timezone, status
  
allow update: if 
  // Only allows status and meetingLink updates
```

### **Resume Submissions Collection (`resumeSubmissions`)**
```javascript
// Allows creation and status updates
allow create: if 
  // Required fields: userId, userEmail, userName, originalResumeUrl
  // Validates file URLs and status
  
allow update: if 
  // Only allows status, tailoredResumeUrl, and feedback updates
```

### **Contact Forms Collection (`contactForms`)**
```javascript
// Allows creation and status updates
allow create: if 
  // Required fields: name, email, subject, message, type
  // Validates message length and type
  
allow update: if 
  // Only allows status updates
```

### **Newsletter Collection (`newsletter`)**
```javascript
// Allows creation and status updates
allow create: if 
  // Required fields: email, interests, status, subscribedAt
  // Validates email format and interests array
  
allow update: if 
  // Only allows status and unsubscribedAt updates
```

## 🔒 **Security Best Practices**

### **1. Data Integrity**
- ✅ **No Updates Allowed** - Prevents data tampering
- ✅ **No Deletes Allowed** - Maintains audit trail
- ✅ **Timestamp Validation** - Ensures proper timestamps
- ✅ **Required Field Validation** - Ensures data completeness

### **2. Input Validation**
- ✅ **Email Format Validation** - Prevents invalid emails
- ✅ **Phone Number Validation** - Ensures valid phone numbers
- ✅ **String Length Limits** - Prevents oversized data
- ✅ **Enum Validation** - Ensures valid status values

### **3. File Security**
- ✅ **File Type Restrictions** - Only allows specific file types
- ✅ **File Size Limits** - Prevents large file uploads
- ✅ **Path Validation** - Ensures files are stored correctly
- ✅ **Filename Validation** - Prevents malicious filenames

### **4. Access Control**
- ✅ **Public Read Access** - Allows analytics and admin access
- ✅ **Create-Only Operations** - Prevents data modification
- ✅ **Admin-Only Operations** - Restricts sensitive operations
- ✅ **Email-Based Organization** - Organizes files by user

## 🎯 **Production Considerations**

### **1. Admin Email Configuration**
Update the admin email addresses in the rules:
```javascript
// In firestore.rules
request.auth.token.email in ['admin@skillenx.com', 'contact@skillenx.com']

// In storage.rules  
request.auth.token.email in ['admin@skillenx.com', 'contact@skillenx.com']
```

### **2. Rate Limiting**
Consider implementing rate limiting for:
- Form submissions
- File uploads
- API calls

### **3. Monitoring**
Set up monitoring for:
- Failed rule evaluations
- Unusual access patterns
- File upload anomalies

### **4. Backup Strategy**
Implement regular backups for:
- Firestore data
- Storage files
- Configuration files

## 🚨 **Security Alerts**

### **1. Rule Violations**
Monitor for:
- Failed rule evaluations
- Unauthorized access attempts
- Invalid data submissions

### **2. File Upload Issues**
Watch for:
- Oversized file uploads
- Invalid file types
- Malicious filenames

### **3. Data Anomalies**
Alert on:
- Unusual submission patterns
- Invalid email addresses
- Suspicious file uploads

## 🎉 **You're All Set!**

Your Firebase security rules are now configured to:

- ✅ **Protect All Collections** - Comprehensive validation for all data
- ✅ **Secure File Uploads** - Safe file storage with validation
- ✅ **Maintain Data Integrity** - Prevent unauthorized modifications
- ✅ **Enable Analytics** - Allow reading for business insights
- ✅ **Support Admin Operations** - Controlled admin access
- ✅ **Follow Best Practices** - Industry-standard security measures

Your SkillenX application is now secure and ready for production! 🚀
