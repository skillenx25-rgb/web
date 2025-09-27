# Email Templates for SkillenX Booking System

## 📧 **Email Templates Setup Guide**

### **1. EmailJS Setup (Required)**

#### **Step 1: Create EmailJS Account**
1. Go to [EmailJS.com](https://www.emailjs.com/)
2. Sign up for a free account
3. Create a new service (Gmail, Outlook, etc.)

#### **Step 2: Get Your Credentials**
After setting up EmailJS, you'll get:
- **Service ID**: `service_xxxxxxxxx`
- **Template ID**: `template_xxxxxxxxx`
- **Public Key**: `xxxxxxxxxxxxxxxx`

#### **Step 3: Update Configuration**
Replace the placeholders in `src/services/emailService.ts`:
```typescript
const EMAILJS_SERVICE_ID = 'your_service_id'; // Replace with your actual service ID
const EMAILJS_TEMPLATE_ID = 'your_template_id'; // Replace with your actual template ID
const EMAILJS_PUBLIC_KEY = 'your_public_key'; // Replace with your actual public key
```

### **2. Email Templates**

#### **Template 1: Booking Confirmation (Customer)**

**Subject:** `Mock Interview Booking Confirmed - SkillenX`

**Template Variables:**
- `{{to_name}}` - Customer's name
- `{{booking_id}}` - Booking ID
- `{{interview_date}}` - Interview date
- `{{interview_time}}` - Interview time
- `{{experience_level}}` - Experience level
- `{{industry}}` - Industry
- `{{position}}` - Position
- `{{company}}` - Company
- `{{notes}}` - Additional notes
- `{{meeting_link}}` - Meeting link (if available)

**Email Body:**
```html
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Mock Interview Booking Confirmed</title>
</head>
<body style="font-family: Arial, sans-serif; line-height: 1.6; color: #333;">
    <div style="max-width: 600px; margin: 0 auto; padding: 20px;">
        <div style="text-align: center; margin-bottom: 30px;">
            <h1 style="color: #2563eb;">SkillenX</h1>
            <p style="color: #666; font-size: 18px;">From Skills to Success</p>
        </div>
        
        <h2 style="color: #2563eb;">🎉 Mock Interview Booking Confirmed!</h2>
        
        <p>Dear {{to_name}},</p>
        
        <p>Thank you for booking a mock interview with SkillenX! We're excited to help you prepare for your career success.</p>
        
        <div style="background-color: #f8fafc; padding: 20px; border-radius: 8px; margin: 20px 0;">
            <h3 style="color: #2563eb; margin-top: 0;">📋 Booking Details</h3>
            <p><strong>Booking ID:</strong> {{booking_id}}</p>
            <p><strong>Interview Date:</strong> {{interview_date}}</p>
            <p><strong>Interview Time:</strong> {{interview_time}}</p>
            <p><strong>Experience Level:</strong> {{experience_level}}</p>
            <p><strong>Industry:</strong> {{industry}}</p>
            <p><strong>Position:</strong> {{position}}</p>
            <p><strong>Company:</strong> {{company}}</p>
            <p><strong>Additional Notes:</strong> {{notes}}</p>
        </div>
        
        <div style="background-color: #ecfdf5; padding: 20px; border-radius: 8px; margin: 20px 0;">
            <h3 style="color: #059669; margin-top: 0;">🔗 Meeting Link</h3>
            <p><strong>Meeting Link:</strong> {{meeting_link}}</p>
            <p><em>Note: The meeting link will be provided 24 hours before your scheduled interview.</em></p>
        </div>
        
        <div style="background-color: #fef3c7; padding: 20px; border-radius: 8px; margin: 20px 0;">
            <h3 style="color: #d97706; margin-top: 0;">📝 What to Expect</h3>
            <ul>
                <li>Professional mock interview tailored to your industry</li>
                <li>Detailed feedback on your performance</li>
                <li>Tips for improvement and career growth</li>
                <li>Resume optimization suggestions</li>
            </ul>
        </div>
        
        <div style="background-color: #f0f9ff; padding: 20px; border-radius: 8px; margin: 20px 0;">
            <h3 style="color: #0284c7; margin-top: 0;">📞 Need Help?</h3>
            <p>If you have any questions or need to reschedule, please contact us:</p>
            <p><strong>Email:</strong> contact@skillenx.com</p>
            <p><strong>Phone:</strong> +91-XXXXXXXXXX</p>
        </div>
        
        <p>We look forward to helping you succeed in your career journey!</p>
        
        <p>Best regards,<br>
        <strong>The SkillenX Team</strong></p>
        
        <hr style="border: none; border-top: 1px solid #e5e7eb; margin: 30px 0;">
        <p style="font-size: 12px; color: #666; text-align: center;">
            © 2025 SkillenX. All rights reserved.<br>
            From Skills to Success
        </p>
    </div>
</body>
</html>
```

#### **Template 2: Admin Notification**

**Subject:** `New Mock Interview Booking - {{customer_name}}`

**Template Variables:**
- `{{admin_name}}` - Admin name
- `{{customer_name}}` - Customer name
- `{{customer_email}}` - Customer email
- `{{booking_id}}` - Booking ID
- `{{interview_date}}` - Interview date
- `{{interview_time}}` - Interview time
- `{{experience_level}}` - Experience level
- `{{industry}}` - Industry
- `{{position}}` - Position
- `{{company}}` - Company
- `{{notes}}` - Additional notes
- `{{payment_screenshot_url}}` - Payment screenshot

**Email Body:**
```html
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>New Mock Interview Booking</title>
</head>
<body style="font-family: Arial, sans-serif; line-height: 1.6; color: #333;">
    <div style="max-width: 600px; margin: 0 auto; padding: 20px;">
        <h1 style="color: #dc2626;">🚨 New Mock Interview Booking</h1>
        
        <p>Dear {{admin_name}},</p>
        
        <p>A new mock interview has been booked through the SkillenX platform.</p>
        
        <div style="background-color: #fef2f2; padding: 20px; border-radius: 8px; margin: 20px 0;">
            <h3 style="color: #dc2626; margin-top: 0;">👤 Customer Information</h3>
            <p><strong>Name:</strong> {{customer_name}}</p>
            <p><strong>Email:</strong> {{customer_email}}</p>
            <p><strong>Booking ID:</strong> {{booking_id}}</p>
        </div>
        
        <div style="background-color: #f8fafc; padding: 20px; border-radius: 8px; margin: 20px 0;">
            <h3 style="color: #2563eb; margin-top: 0;">📋 Interview Details</h3>
            <p><strong>Interview Date:</strong> {{interview_date}}</p>
            <p><strong>Interview Time:</strong> {{interview_time}}</p>
            <p><strong>Experience Level:</strong> {{experience_level}}</p>
            <p><strong>Industry:</strong> {{industry}}</p>
            <p><strong>Position:</strong> {{position}}</p>
            <p><strong>Company:</strong> {{company}}</p>
            <p><strong>Additional Notes:</strong> {{notes}}</p>
        </div>
        
        <div style="background-color: #f0f9ff; padding: 20px; border-radius: 8px; margin: 20px 0;">
            <h3 style="color: #0284c7; margin-top: 0;">💳 Payment Information</h3>
            <p><strong>Payment Screenshot:</strong> {{payment_screenshot_url}}</p>
            <p><em>Please verify the payment before confirming the interview.</em></p>
        </div>
        
        <div style="background-color: #ecfdf5; padding: 20px; border-radius: 8px; margin: 20px 0;">
            <h3 style="color: #059669; margin-top: 0;">✅ Next Steps</h3>
            <ol>
                <li>Verify the payment screenshot</li>
                <li>Confirm the interview slot</li>
                <li>Send meeting link to customer</li>
                <li>Prepare interview materials</li>
            </ol>
        </div>
        
        <p>Please take action on this booking within 24 hours.</p>
        
        <p>Best regards,<br>
        <strong>SkillenX Booking System</strong></p>
    </div>
</body>
</html>
```

#### **Template 3: Meeting Link Update**

**Subject:** `Meeting Link for Your Mock Interview - SkillenX`

**Template Variables:**
- `{{to_name}}` - Customer name
- `{{booking_id}}` - Booking ID
- `{{interview_date}}` - Interview date
- `{{interview_time}}` - Interview time
- `{{meeting_link}}` - Meeting link

**Email Body:**
```html
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Meeting Link for Mock Interview</title>
</head>
<body style="font-family: Arial, sans-serif; line-height: 1.6; color: #333;">
    <div style="max-width: 600px; margin: 0 auto; padding: 20px;">
        <div style="text-align: center; margin-bottom: 30px;">
            <h1 style="color: #2563eb;">SkillenX</h1>
            <p style="color: #666; font-size: 18px;">From Skills to Success</p>
        </div>
        
        <h2 style="color: #2563eb;">🔗 Your Meeting Link is Ready!</h2>
        
        <p>Dear {{to_name}},</p>
        
        <p>Your mock interview meeting link is now available. Please save this information for your upcoming interview.</p>
        
        <div style="background-color: #ecfdf5; padding: 20px; border-radius: 8px; margin: 20px 0;">
            <h3 style="color: #059669; margin-top: 0;">📅 Interview Details</h3>
            <p><strong>Booking ID:</strong> {{booking_id}}</p>
            <p><strong>Interview Date:</strong> {{interview_date}}</p>
            <p><strong>Interview Time:</strong> {{interview_time}}</p>
        </div>
        
        <div style="background-color: #f0f9ff; padding: 20px; border-radius: 8px; margin: 20px 0;">
            <h3 style="color: #0284c7; margin-top: 0;">🔗 Meeting Link</h3>
            <p><strong>Click here to join:</strong> <a href="{{meeting_link}}" style="color: #2563eb;">{{meeting_link}}</a></p>
            <p><em>Please join 5 minutes before your scheduled time.</em></p>
        </div>
        
        <div style="background-color: #fef3c7; padding: 20px; border-radius: 8px; margin: 20px 0;">
            <h3 style="color: #d97706; margin-top: 0;">💡 Tips for Success</h3>
            <ul>
                <li>Test your camera and microphone beforehand</li>
                <li>Ensure good lighting and quiet environment</li>
                <li>Have your resume ready for reference</li>
                <li>Prepare questions about the role/company</li>
            </ul>
        </div>
        
        <p>We look forward to your interview!</p>
        
        <p>Best regards,<br>
        <strong>The SkillenX Team</strong></p>
    </div>
</body>
</html>
```

### **3. Setup Instructions**

1. **Create EmailJS Account** and get your credentials
2. **Update the configuration** in `src/services/emailService.ts`
3. **Create the email templates** in your EmailJS dashboard
4. **Test the email functionality** by making a booking

### **4. Email Features**

✅ **Automatic Confirmation** - Customer receives booking confirmation  
✅ **Admin Notifications** - You receive notification of new bookings  
✅ **Meeting Link Updates** - Send meeting links when ready  
✅ **Professional Templates** - Branded email templates  
✅ **Payment Verification** - Admin can verify payment screenshots  

Your booking system will now send automatic emails to both customers and admins! 🎉
