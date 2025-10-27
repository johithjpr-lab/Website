# Quick Start Guide

## Test the System in 5 Minutes

### Step 1: Create a Management User
1. The app is already running
2. You'll see the login page
3. Since no users exist yet, you need to create them via Supabase Dashboard

### Step 2: Using Supabase Dashboard
1. Go to your Supabase project dashboard
2. Navigate to Authentication → Users
3. Click "Add User" or use SQL Editor

### Step 3: Create Test Users via SQL

Run this SQL in the Supabase SQL Editor:

```sql
-- First, you need to sign up users through the auth system
-- Unfortunately, we cannot create auth users directly via SQL for security reasons
-- You must use the Supabase Dashboard or the application's signup (if implemented)

-- However, for DEMO purposes, here's what the data structure looks like:

-- Example: After creating auth users, add their profiles:

-- Management User Profile
INSERT INTO profiles (id, email, full_name, role, phone)
VALUES
  -- Replace with actual auth user UUID
  ('00000000-0000-0000-0000-000000000001', 'admin@demo.com', 'Admin User', 'management', '1234567890');

-- Staff User Profile
INSERT INTO profiles (id, email, full_name, role, phone)
VALUES
  ('00000000-0000-0000-0000-000000000002', 'staff@demo.com', 'Jane Smith', 'staff', '0987654321');

-- Student User Profile
INSERT INTO profiles (id, email, full_name, role, phone)
VALUES
  ('00000000-0000-0000-0000-000000000003', 'student@demo.com', 'John Doe', 'student', '5551234567');
```

### Step 4: Add Student and Staff Records

```sql
-- Add staff record
INSERT INTO staff (user_id, employee_id, designation, department, joining_date)
VALUES ('00000000-0000-0000-0000-000000000002', 'EMP2024001', 'Senior Instructor', 'IT Department', '2024-01-01');

-- Get a course ID first
SELECT id FROM courses LIMIT 1;

-- Add student record (replace course_id with actual value)
INSERT INTO students (user_id, enrollment_number, course_id, enrollment_date, status, assigned_staff_id)
VALUES ('00000000-0000-0000-0000-000000000003', 'STU2024001', 'course-id-here', '2024-01-15', 'active', '00000000-0000-0000-0000-000000000002');

-- Get student record ID
SELECT id FROM students WHERE enrollment_number = 'STU2024001';

-- Add fee record (replace student_id and course_id with actual values)
INSERT INTO fees (student_id, course_id, total_amount, paid_amount, due_amount, due_date, status)
VALUES ('student-id-here', 'course-id-here', 25000, 5000, 20000, '2024-12-31', 'partial');

-- Add a payment record
INSERT INTO payments (fee_id, student_id, amount, payment_method, transaction_id, payment_date, status)
VALUES ('fee-id-here', 'student-id-here', 5000, 'card', 'TXN123456789', NOW(), 'completed');
```

## Easier Alternative: Create Users Through Code

Since direct SQL user creation has security restrictions, here's the recommended approach:

### Option 1: Use Supabase Dashboard
1. Go to Authentication → Users → Add User
2. Create users with:
   - admin@demo.com / password123
   - staff@demo.com / password123
   - student@demo.com / password123
3. Note their UUIDs
4. Run the SQL above with actual UUIDs

### Option 2: Temporarily Add Signup Page
You can temporarily create a signup component to add test users, then remove it.

## Testing Each Role

### As Management (admin@demo.com)
- Full access to all features
- Create/edit/delete courses, students, fees
- View all reports and analytics
- Manage system-wide data

### As Staff (staff@demo.com)
- Read-only access to student data
- View all students and their details
- Access reports and analytics
- Cannot modify any data

### As Student (student@demo.com)
- View personal fee details
- See assigned staff information
- Check course status
- Make payments
- View payment history

## Default Credentials (After Setup)
```
Management: admin@demo.com / [your-password]
Staff: staff@demo.com / [your-password]
Student: student@demo.com / [your-password]
```

## Features to Test

### Student Portal
✅ Dashboard with fee summary cards
✅ View detailed fee breakdown
✅ Make online payments
✅ View assigned staff details
✅ Check course information
✅ Payment history table

### Staff Portal
✅ View all students table
✅ Fee collection reports
✅ Student statistics
✅ Recent payments list
✅ Course enrollment breakdown

### Management Portal
✅ System overview dashboard
✅ Add/edit/delete courses
✅ Manage student records
✅ View and manage staff
✅ Create and track fees
✅ Comprehensive CRUD operations

## Animations to Notice

- **Page Load**: Smooth fade-in effect
- **Dashboard Cards**: Staggered slide-up animations
- **Buttons**: Hover scale and color transitions
- **Forms**: Input focus effects
- **Modals**: Slide-up entrance animation
- **Loading**: Spinning loader during data fetch
- **Errors**: Shake animation on error messages
- **Tables**: Row hover effects

## Responsive Design Test

Test on different screen sizes:
- **Desktop** (1920px+): Full layout with all features
- **Tablet** (768px-1024px): Adjusted grid layouts
- **Mobile** (320px-767px): Stacked layouts, hamburger menu

## Need Help?

Refer to SETUP.md for detailed instructions or check the Supabase Dashboard for debugging database issues.
