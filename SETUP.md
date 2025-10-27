# Computer Education Institute Management System - Setup Guide

## Overview
A comprehensive management system for computer education institutes with role-based access control for students, staff, and management.

## Features

### Student Portal
- View personal fee details and payment history
- See assigned staff/handler information
- Check course enrollment status and details
- Make online payments through integrated payment gateway
- Real-time payment tracking

### Staff Portal
- Read-only access to all student information
- View student enrollment and course details
- Access comprehensive fee collection reports
- Monitor student performance metrics
- Generate automated reports for management

### Management Portal
- Full CRUD operations on all system data
- Manage students, staff, courses, and fees
- Complete visibility into all system operations
- Create and edit courses with fee structures
- Assign staff to students
- Generate and download reports
- Real-time revenue and payment tracking

## Technology Stack
- **Frontend**: React 18 with TypeScript
- **Styling**: Tailwind CSS with custom animations
- **Backend**: Supabase (PostgreSQL database + Authentication)
- **Icons**: Lucide React
- **Build Tool**: Vite

## Getting Started

### 1. Database Setup
The database schema has already been created with the following tables:
- `profiles` - User profiles with role information
- `courses` - Available courses
- `students` - Student-specific data
- `staff` - Staff-specific data
- `fees` - Fee tracking
- `payments` - Payment transactions
- `reports` - Automated reports

Sample courses have been added to the database.

### 2. Create Test Users

To test the system, you need to create users for each role. Use the Supabase Dashboard or the signup functionality:

#### Management User
```
Email: admin@institute.com
Password: [choose-secure-password]
Role: management
```

#### Staff User
```
Email: staff@institute.com
Password: [choose-secure-password]
Role: staff
```

#### Student User
```
Email: student@institute.com
Password: [choose-secure-password]
Role: student
```

### 3. Create User Profiles

After creating auth users through signup, manually insert profiles:

```sql
-- For management user (replace 'user-uuid' with actual UUID from auth.users)
INSERT INTO profiles (id, email, full_name, role, phone)
VALUES ('user-uuid', 'admin@institute.com', 'Admin User', 'management', '1234567890');

-- For staff user
INSERT INTO profiles (id, email, full_name, role, phone)
VALUES ('user-uuid', 'staff@institute.com', 'Staff Member', 'staff', '0987654321');

-- For student user
INSERT INTO profiles (id, email, full_name, role, phone)
VALUES ('user-uuid', 'student@institute.com', 'Student Name', 'student', '5551234567');
```

### 4. Add Student Record

```sql
-- Get a course_id from the courses table first
-- Then insert student record (replace UUIDs with actual values)
INSERT INTO students (user_id, enrollment_number, course_id, enrollment_date, status)
VALUES ('student-user-uuid', 'STU2024001', 'course-uuid', '2024-01-15', 'active');
```

### 5. Add Staff Record

```sql
-- Insert staff record (replace UUID with actual staff user UUID)
INSERT INTO staff (user_id, employee_id, designation, department, joining_date)
VALUES ('staff-user-uuid', 'EMP2024001', 'Senior Instructor', 'Computer Science', '2024-01-01');
```

### 6. Create Fee Records

```sql
-- Create a fee for the student (replace UUIDs with actual values)
INSERT INTO fees (student_id, course_id, total_amount, paid_amount, due_amount, due_date, status)
VALUES ('student-record-uuid', 'course-uuid', 25000, 0, 25000, '2024-12-31', 'pending');
```

## Using the System

### Login
1. Navigate to the application
2. Enter your email and password
3. You'll be automatically redirected to your role-specific dashboard

### Student Dashboard
- View all fee details and payment status
- Click "Make Payment" on any pending fee
- Select payment method (Card, UPI, Bank Transfer)
- Enter amount and process payment
- View payment history in the table below

### Staff Dashboard
- View all students with their enrollment details
- Access comprehensive reports including:
  - Fee collection statistics
  - Student enrollment metrics
  - Recent payment transactions
  - Course enrollment breakdown

### Management Dashboard
- **Overview Tab**: Quick summary of recent activities
- **Students Tab**: Add, edit, or delete student records
- **Staff Tab**: View and manage staff members
- **Courses Tab**: Create, edit, or delete courses
- **Fees Tab**: Add new fee records and manage existing ones

## Design Features

### Responsive Design
- Fully responsive across desktop (1920px+), tablet (768px-1024px), and mobile (320px-767px)
- Touch-optimized interface for mobile devices
- Adaptive layouts and navigation

### Animations & Micro-interactions
- **Page Transitions**: Smooth fade-in animations when loading views
- **Button Hovers**: Scale and color transitions on interactive elements
- **Loading States**: Animated spinners during data fetching
- **Form Interactions**: Input focus effects and validation feedback
- **Card Animations**: Staggered slide-up animations for dashboard cards
- **Error Feedback**: Shake animation for error messages
- **Modal Transitions**: Smooth slide-up animations for dialogs

### Accessibility
- All animations respect `prefers-reduced-motion` setting
- Proper ARIA labels and semantic HTML
- Keyboard navigation support
- Sufficient color contrast ratios

## Payment Gateway

The system includes a simulated payment gateway for demonstration:
- Supports Card, UPI, and Bank Transfer methods
- Generates unique transaction IDs
- Updates fee records in real-time
- Maintains complete payment history

For production deployment, integrate a real payment gateway like:
- Razorpay
- Stripe
- PayU
- CCAvenue

## Security Features

### Row Level Security (RLS)
- Students can only view their own data
- Staff has read-only access to students and reports
- Management has full CRUD access to all data
- Policies enforced at database level

### Authentication
- Secure JWT-based authentication via Supabase Auth
- Email/password authentication
- Session management with automatic token refresh
- Secure password requirements

## Reports & Analytics

The system generates automated reports including:
- **Fee Collection Report**: Total collected vs. pending fees
- **Student Statistics**: Active vs. inactive students
- **Recent Payments**: Transaction history
- **Course Enrollment**: Students per course breakdown

## Development

```bash
# Install dependencies
npm install

# Run development server
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview
```

## Environment Variables

The following environment variables are already configured:
- `VITE_SUPABASE_URL`: Your Supabase project URL
- `VITE_SUPABASE_ANON_KEY`: Your Supabase anonymous key

## Troubleshooting

### Cannot Login
- Verify the user exists in the auth.users table
- Ensure a profile record exists with the correct role
- Check password is correct

### Student Cannot See Data
- Verify student record exists in students table
- Ensure student.user_id matches the profile.id
- Check RLS policies are enabled

### Payment Not Processing
- Check fee record exists for the student
- Verify due_amount is greater than 0
- Ensure payment amount is valid

## Future Enhancements

Potential features to add:
- Email notifications for fee reminders
- SMS integration for payment confirmations
- Attendance tracking system
- Grade/performance management
- Certificate generation
- Parent portal access
- Bulk operations for management
- Advanced analytics dashboard
- Export reports to PDF/Excel
- Integration with real payment gateways

## Support

For issues or questions, contact the development team or refer to the Supabase documentation for database-related queries.
