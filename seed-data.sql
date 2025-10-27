-- Seed data for Computer Education Institute Management System
-- This file contains sample data for testing the system

-- Sample Courses
INSERT INTO courses (name, description, duration_months, fee_amount, is_active) VALUES
('Web Development Fundamentals', 'Learn HTML, CSS, JavaScript and modern web development', 6, 25000, true),
('Python Programming', 'Master Python from basics to advanced concepts', 4, 18000, true),
('Data Science with Python', 'Learn data analysis, visualization and machine learning', 8, 45000, true),
('Mobile App Development', 'Build iOS and Android apps using React Native', 6, 35000, true),
('Cloud Computing (AWS)', 'Learn AWS services and cloud architecture', 5, 30000, true);

-- Note: To create actual users, you need to use Supabase Auth signup
-- After creating users via signup, you can manually add student/staff records linking to those profiles

-- Example: If you create a user with email 'student1@example.com' and get their UUID,
-- you can then insert their student record:
-- INSERT INTO students (user_id, enrollment_number, course_id, enrollment_date, status)
-- VALUES ('user-uuid-here', 'STU2024001', 'course-uuid-here', '2024-01-15', 'active');

-- Example: For staff members after user creation:
-- INSERT INTO staff (user_id, employee_id, designation, department, joining_date)
-- VALUES ('user-uuid-here', 'EMP2024001', 'Senior Instructor', 'Computer Science', '2024-01-01');
