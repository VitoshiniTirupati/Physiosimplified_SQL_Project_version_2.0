# INSERTING DATA INTO ALL THE TABLES

# 1. USERS TABLE
INSERT INTO Users
(full_name, email, phone_number, created_at)
VALUES
('Aarav Sharma', 'aarav@example.com', '9000000001', '2026-01-05 10:30:00'),
('Priya Reddy', 'priya@example.com', '9000000002', '2026-01-12 11:00:00'),
('Rahul Kumar', 'rahul@example.com', '9000000003', '2026-02-02 09:15:00'),
('Sneha Rao', 'sneha@example.com', '9000000004', '2026-02-15 14:20:00'),
('Karthik Nair', 'karthik@example.com', '9000000005', '2026-03-01 12:00:00'),
('Ananya Gupta', 'ananya@example.com', '9000000006', '2026-03-18 16:45:00'),
('Vikram Patel', 'vikram@example.com', '9000000007', '2026-04-04 10:00:00'),
('Divya Menon', 'divya@example.com', '9000000008', '2026-04-20 13:30:00'),
('Arjun Reddy', 'arjun@example.com', '9000000009', '2026-05-07 09:45:00'),
('Meera Iyer', 'meera@example.com', '9000000010', '2026-05-22 15:10:00'),
('Rohan Das', 'rohan@example.com', '9000000011', '2026-06-03 11:30:00'),
('Kavya Singh', 'kavya@example.com', '9000000012', '2026-06-19 14:00:00'),
('Aditya Verma', 'aditya@example.com', '9000000013', '2026-07-08 10:15:00'),
('Pooja Nair', 'pooja@example.com', '9000000014', '2026-07-25 12:45:00'),
('Sanjay Rao', 'sanjay@example.com', '9000000015', '2026-08-11 09:30:00'),
('Ishita Shah', 'ishita@example.com', '9000000016', '2026-08-28 16:00:00'),
('Manish Kumar', 'manish@example.com', '9000000017', '2026-09-09 11:15:00'),
('Neha Joshi', 'neha@example.com', '9000000018', '2026-09-23 13:20:00'),
('Varun Reddy', 'varun@example.com', '9000000019', '2026-10-12 10:45:00'),
('Aditi Rao', 'aditi@example.com', '9000000020', '2026-11-05 15:30:00');


# 3. PLATFORM_ACCOUNTS - 28 users where 8 are registered on both platforms
INSERT INTO User_Platform_Accounts
(user_id, platform_id, registration_date)
VALUES
# Learn registrations - 15 USERS
(1, 1, '2026-01-05'),
(2, 1, '2026-01-12'),
(3, 1, '2026-02-02'),
(4, 1, '2026-02-15'),
(5, 1, '2026-03-01'),
(6, 1, '2026-03-18'),
(7, 1, '2026-04-04'),
(8, 1, '2026-04-20'),
(9, 1, '2026-05-07'),
(10, 1, '2026-05-22'),
(11, 1, '2026-06-03'),
(12, 1, '2026-06-19'),
(13, 1, '2026-07-08'),
(14, 1, '2026-07-25'),
(15, 1, '2026-08-11'),

# Grow registrations - 13 USERS
(1, 2, '2026-01-10'),
(3, 2, '2026-02-10'),
(5, 2, '2026-03-05'),
(7, 2, '2026-04-10'),
(9, 2, '2026-05-12'),
(11, 2, '2026-06-10'),
(13, 2, '2026-07-15'),
(15, 2, '2026-08-20'),
(16, 2, '2026-08-28'),
(17, 2, '2026-09-09'),
(18, 2, '2026-09-23'),
(19, 2, '2026-10-12'),
(20, 2, '2026-11-05');



SELECT
    u.full_name,
    p.platform_name,
    upa.registration_date
FROM User_Platform_Accounts upa
JOIN Users u
    ON upa.user_id = u.user_id
JOIN Platforms p
    ON upa.platform_id = p.platform_id
ORDER BY u.user_id;


# 4. INSTRUCTORS TABLE
INSERT INTO Instructors (instructor_name, email) VALUES
('Dr. Anil Kumar', 'anil@example.com'),
('Dr. Priya Sharma', 'priya.instructor@example.com'),
('Dr. Ravi Menon', 'ravi@example.com'),
('Dr. Sneha Reddy', 'sneha.instructor@example.com'),
('Dr. Kiran Rao', 'kiran@example.com');

SELECT * FROM instructors;


# 5. COURSES TABLE
INSERT INTO Courses (instructor_id, course_name, description) VALUES
(1, 'Biomechanics', 'Study of mechanics applied to human movement'),
(2, 'Antenatal Care', 'Physiotherapy care during pregnancy'),
(3, 'Research Methodology', 'Fundamentals of clinical research'),
(4, 'Exercise Physiology', 'Study of physiological responses to exercise'),
(5, 'ICU Management', 'Physiotherapy practices in intensive care'),
(1, 'Musculoskeletal Physiotherapy', 'Assessment and treatment of musculoskeletal conditions'),
(2, 'Neuro Physiotherapy', 'Rehabilitation for neurological conditions'),
(3, 'Sports Physiotherapy', 'Injury prevention and rehabilitation in sports');



# checking the JOIN of INSTRUCTORS & COURSES table
SELECT
    c.course_id,
    c.course_name,
    i.instructor_name
FROM Courses c
JOIN Instructors i
    ON c.instructor_id = i.instructor_id
ORDER BY c.course_id;




# 6. COURSE_PACKAGES
INSERT INTO Course_Packages
(course_id, package_name, package_description, price, is_active)
VALUES
#Biomechanics (Course 1)
(1, 'Basic', 'Access to basic course content', 999, TRUE),
(1, 'Standard', 'Course content with additional resources', 1499, TRUE),
(1, 'Premium', 'Complete course access with bonus materials', 1999, TRUE),

#Antenatal Care (Course 2)
(2, 'Basic', 'Basic learning materials', 799, TRUE),
(2, 'Standard', 'Learning materials with practical sessions', 1299, TRUE),

#Research Methodology (Course 3)
(3, 'Basic', 'Introduction to research methodology', 1199, TRUE),
(3, 'Standard', 'Complete research methodology course', 1799, TRUE),
(3, 'Premium', 'Complete course with additional resources', 2299, TRUE),

#Exercise Physiology (Course 4)
(4, 'Basic', 'Basic course access', 699, TRUE),
(4, 'Standard', 'Full course access', 1199, TRUE),

#ICU Management (Course 5)
(5, 'Basic', 'Basic ICU management lessons', 899, TRUE),
(5, 'Standard', 'Complete ICU management course', 1499, TRUE),

#Musculoskeletal Physiotherapy (Course 6)
(6, 'Basic', 'Basic course access', 999, TRUE),
(6, 'Standard', 'Complete course access', 1599, TRUE),

#Neuro Physiotherapy (Course 7)
(7, 'Basic', 'Basic learning package', 1099, TRUE),
(7, 'Standard', 'Complete learning package', 1699, TRUE),

#Sports Physiotherapy (Course 8)
(8, 'Basic', 'Basic sports physiotherapy lessons', 899, TRUE),
(8, 'Standard', 'Complete sports physiotherapy lessons', 1499, TRUE),
(8, 'Premium', 'Complete package with additional resources', 1999, TRUE);

# JOIN the tables COURSES & COURSE_PACKAGE to set all courses along with its packages
SELECT
    cp.package_id,
    c.course_name,
    cp.package_name,
    cp.price
FROM Course_Packages cp
JOIN Courses c
    ON cp.course_id = c.course_id
ORDER BY c.course_id, cp.price;



# 7. COURSE_ENROLLMENTS
INSERT INTO Course_Enrollments
(user_id, package_id, enrollment_date, amount_paid, payment_status)
VALUES
(1, 1, '2026-01-10', 999, 'Paid'),
(2, 2, '2026-01-15', 1499, 'Paid'),
(3, 4, '2026-02-05', 799, 'Paid'),
(4, 6, '2026-02-20', 1199, 'Paid'),
(5, 7, '2026-03-05', 1799, 'Paid'),
(6, 9, '2026-03-22', 699, 'Paid'),
(7, 11, '2026-04-10', 899, 'Paid'),
(8, 13, '2026-04-25', 999, 'Paid'),
(9, 15, '2026-05-10', 1099, 'Paid'),
(10, 17, '2026-05-25', 899, 'Paid'),
(11, 3, '2026-06-05', 1999, 'Paid'),
(12, 5, '2026-06-20', 1299, 'Paid'),
(13, 8, '2026-07-10', 2299, 'Paid'),
(14, 10, '2026-07-25', 1199, 'Paid'),
(15, 12, '2026-08-05', 1499, 'Paid'),
(16, 14, '2026-08-20', 1599, 'Paid'),
(17, 16, '2026-09-05', 1699, 'Paid'),
(18, 18, '2026-09-20', 1499, 'Paid'),
(19, 19, '2026-10-10', 1999, 'Paid'),
(20, 1, '2026-10-25', 999, 'Paid'),
#user buying the courses again
(1, 2, '2026-11-05', 1499, 'Paid'),
(3, 6, '2026-11-10', 1199, 'Pending'),
(5, 9, '2026-11-12', 699, 'Failed'),
(7, 13, '2026-11-15', 999, 'Paid'),
(9, 15, '2026-11-18', 1099, 'Pending'),
(11, 17, '2026-11-20', 899, 'Paid'),
(13, 3, '2026-11-22', 1999, 'Refunded'),
(15, 5, '2026-11-25', 1299, 'Paid'),
(17, 8, '2026-11-27', 2299, 'Paid'),
(19, 10, '2026-11-30', 1199, 'Pending');

# JOINING 6 & 7 tables
SELECT
    e.enrollment_id,
    u.full_name,
    c.course_name,
    cp.package_name,
    e.amount_paid,
    e.payment_status,
    e.enrollment_date
FROM Course_Enrollments e
JOIN Users u
    ON e.user_id = u.user_id
JOIN Course_Packages cp
    ON e.package_id = cp.package_id
JOIN Courses c
    ON cp.course_id = c.course_id
ORDER BY e.enrollment_id;



# CONTACT_INQUIRIES
INSERT INTO Contact_Inquiries
(user_id, first_name, last_name, email, whatsapp_number,
 discovery_source, institution, academic_year, message, submitted_at)
VALUES
(1, 'Aarav', 'Sharma', 'aarav@example.com', '9000000001',
 'Instagram', 'ABC College', 'Final Year',
 'I would like to know more about the biomechanics course.',
 '2026-01-15 10:30:00'),

(2, 'Priya', 'Reddy', 'priya@example.com', '9000000002',
 'Google', 'XYZ University', 'Third Year',
 'Please share details about antenatal care packages.',
 '2026-02-10 11:00:00'),

(3, 'Rahul', 'Kumar', 'rahul@example.com', '9000000003',
 'Friend Referral', 'ABC College', 'Intern',
 'I need information about research methodology.',
 '2026-03-05 09:45:00'),

(4, 'Sneha', 'Rao', 'sneha@example.com', '9000000004',
 'Instagram', 'City Physiotherapy College', 'Final Year',
 'Are there any discounts available?',
 '2026-04-12 14:20:00'),

(5, 'Karthik', 'Nair', 'karthik@example.com', '9000000005',
 'Google', 'XYZ University', 'Practitioner',
 'I want to understand the course certification process.',
 '2026-05-08 12:00:00'),

(6, 'Ananya', 'Gupta', 'ananya@example.com', '9000000006',
 'LinkedIn', 'ABC College', 'Third Year',
 'Can I access the course recordings later?',
 '2026-06-14 16:30:00'),

(7, 'Vikram', 'Patel', 'vikram@example.com', '9000000007',
 'Instagram', 'City Physiotherapy College', 'Practitioner',
 'I am interested in ICU management training.',
 '2026-07-09 10:15:00'),

(8, 'Divya', 'Menon', 'divya@example.com', '9000000008',
 'Friend Referral', 'XYZ University', 'Final Year',
 'Please explain the available packages.',
 '2026-08-18 13:45:00'),

(9, 'Arjun', 'Reddy', 'arjun@example.com', '9000000009',
 'Google', 'ABC College', 'Third Year',
 'I want to know about sports physiotherapy.',
 '2026-09-11 11:20:00'),

(10, 'Meera', 'Iyer', 'meera@example.com', '9000000010',
 'LinkedIn', 'City Physiotherapy College', 'Practitioner',
 'Please provide more information about course access.',
 '2026-10-22 15:00:00'),

#Non-registered enquiries - that's  why user_id is NULL
(NULL, 'Ritika', 'Sen', 'ritika@example.com', '9000000021',
 'Instagram', 'Sunrise College', 'Final Year',
 'I would like to know about your available courses.',
 '2026-02-18 10:00:00'),

(NULL, 'Nikhil', 'Joshi', 'nikhil@example.com', '9000000022',
 'Google', 'Greenfield University', 'Practitioner',
 'Please contact me regarding course registration.',
 '2026-04-25 12:30:00'),

(NULL, 'Sanjana', 'Das', 'sanjana@example.com', '9000000023',
 'Friend Referral', 'Sunrise College', 'Third Year',
 'Do you provide certificates after course completion?',
 '2026-07-20 14:15:00'),

(NULL, 'Harish', 'Verma', 'harish@example.com', '9000000024',
 'LinkedIn', 'Greenfield University', 'Intern',
 'I need help selecting a suitable course.',
 '2026-09-15 09:30:00'),

(NULL, 'Tanya', 'Shah', 'tanya@example.com', '9000000025',
 'Instagram', 'Sunrise College', 'Final Year',
 'I want to know about the premium packages.',
 '2026-11-18 16:00:00');
 
 # Obtaining data from contact_inquiries table
 SELECT
    inquiry_id,
    user_id,
    first_name,
    email,
    discovery_source,
    submitted_at
FROM Contact_Inquiries
ORDER BY inquiry_id;



# 9. GROW_TABLES
INSERT INTO Grow_Plans
(plan_name, description, price, duration_days, is_active)
VALUES
('Basic', 'Basic subscription access', 299, 30, TRUE),
('Standard', 'Standard subscription access', 699, 90, TRUE),
('Premium', 'Premium subscription access', 1999, 365, TRUE),
('Student', 'Discounted subscription for students', 499, 90, TRUE);


# 10. GROW_SUBSCRIPTION
INSERT INTO Grow_Subscriptions
(user_id, plan_id, start_date, end_date, amount_paid,
 subscription_status, payment_status)
VALUES
(1, 1, '2026-01-10', '2026-02-09', 299, 'Expired', 'Paid'),
(2, 2, '2026-01-15', '2026-04-15', 699, 'Expired', 'Paid'),
(3, 3, '2026-02-01', '2027-02-01', 1999, 'Active', 'Paid'),
(4, 4, '2026-02-15', '2026-05-16', 499, 'Expired', 'Paid'),
(5, 1, '2026-03-05', '2026-04-04', 299, 'Expired', 'Paid'),
(6, 2, '2026-03-20', '2026-06-18', 699, 'Expired', 'Paid'),
(7, 3, '2026-04-10', '2027-04-10', 1999, 'Active', 'Paid'),
(8, 1, '2026-04-25', '2026-05-25', 299, 'Expired', 'Paid'),
(9, 4, '2026-05-10', '2026-08-08', 499, 'Expired', 'Paid'),
(10, 2, '2026-05-25', '2026-08-23', 699, 'Expired', 'Paid'),

(11, 1, '2026-06-05', '2026-07-05', 299, 'Expired', 'Paid'),
(12, 3, '2026-06-20', '2027-06-20', 1999, 'Active', 'Paid'),
(13, 2, '2026-07-10', '2026-10-08', 699, 'Expired', 'Paid'),
(14, 4, '2026-07-25', '2026-10-23', 499, 'Expired', 'Paid'),
(15, 1, '2026-08-05', '2026-09-04', 299, 'Expired', 'Paid'),
(16, 2, '2026-08-20', '2026-11-18', 699, 'Expired', 'Paid'),
(17, 3, '2026-09-05', '2027-09-05', 1999, 'Active', 'Paid'),
(18, 1, '2026-09-20', '2026-10-20', 299, 'Expired', 'Paid'),
(19, 4, '2026-10-10', '2027-01-08', 499, 'Active', 'Paid'),
(20, 2, '2026-10-25', '2027-01-23', 699, 'Active', 'Paid'),
# Repeated users with different cases
(1, 2, '2026-11-05', '2027-02-03', 699, 'Active', 'Paid'),
(3, 1, '2026-11-10', '2026-12-10', 299, 'Active', 'Pending'),
(5, 3, '2026-11-12', '2027-11-12', 1999, 'Active', 'Failed'),
(7, 4, '2026-11-15', '2027-02-13', 499, 'Active', 'Paid'),
(9, 1, '2026-11-18', '2026-12-18', 299, 'Cancelled', 'Refunded'),
(11, 2, '2026-11-20', '2027-02-18', 699, 'Active', 'Paid'),
(13, 3, '2026-11-22', '2027-11-22', 1999, 'Active', 'Paid'),
(15, 4, '2026-11-25', '2027-02-23', 499, 'Active', 'Pending'),
(17, 1, '2026-11-27', '2026-12-27', 299, 'Cancelled', 'Refunded'),
(19, 2, '2026-11-30', '2027-02-28', 699, 'Active', 'Paid');

# JOIN of GROW_PLANS & GROW_SUBSCRIPTION
SELECT
    s.subscription_id,
    u.full_name,
    p.plan_name,
    s.start_date,
    s.end_date,
    s.amount_paid,
    s.subscription_status,
    s.payment_status
FROM Grow_Subscriptions s
JOIN Users u
    ON s.user_id = u.user_id
JOIN Grow_Plans p
    ON s.plan_id = p.plan_id
ORDER BY s.subscription_id;


# 11. RESEARCH_SERVICES TABLE
INSERT INTO Research_Services
(service_name, description, current_price, is_active)
VALUES
('Sample Size Calculation', 'Calculating appropriate sample sizes for research studies', 1500, TRUE),
('Data Analysis', 'Data processing and analysis for research projects', 3000, TRUE),
('Research Mentorship', 'Guidance and mentorship throughout research projects', 5000, TRUE),
('Statistical Analysis', 'Statistical testing and interpretation of research data', 2500, TRUE),
('Literature Review', 'Literature search and review assistance', 2000, TRUE),
('Research Paper Editing', 'Editing and formatting research papers', 1800, TRUE);

# 12. RESEARCH_REQUESTS TABLE
INSERT INTO Research_Requests
(user_id, service_id, customer_name, email, whatsapp_number,
 institution, request_date, quoted_fee, actual_amount_paid,
 payment_status, request_status, completed_date)
VALUES
(1, 1, 'Aarav Sharma', 'aarav@example.com', '9000000001',
 'ABC College', '2026-01-12', 1500, 1500, 'Paid', 'Completed', '2026-01-25'),

(2, 2, 'Priya Reddy', 'priya@example.com', '9000000002',
 'XYZ University', '2026-02-05', 3000, 1500, 'Pending', 'In Progress', NULL),

(3, 3, 'Rahul Kumar', 'rahul@example.com', '9000000003',
 'ABC College', '2026-02-18', 5000, 5000, 'Paid', 'Completed', '2026-03-15'),

(4, 4, 'Sneha Rao', 'sneha@example.com', '9000000004',
 'City Physiotherapy College', '2026-03-10', 2500, 2500, 'Paid', 'Completed', '2026-03-20'),

(5, 5, 'Karthik Nair', 'karthik@example.com', '9000000005',
 'XYZ University', '2026-03-25', 2000, 0, 'Pending', 'Submitted', NULL),

(6, 6, 'Ananya Gupta', 'ananya@example.com', '9000000006',
 'ABC College', '2026-04-08', 1800, 1800, 'Paid', 'Completed', '2026-04-18'),

(7, 1, 'Vikram Patel', 'vikram@example.com', '9000000007',
 'City Physiotherapy College', '2026-04-22', 1500, 1500, 'Paid', 'Approved', NULL),

(8, 2, 'Divya Menon', 'divya@example.com', '9000000008',
 'XYZ University', '2026-05-05', 3000, 0, 'Failed', 'Submitted', NULL),

(9, 3, 'Arjun Reddy', 'arjun@example.com', '9000000009',
 'ABC College', '2026-05-18', 5000, 2500, 'Pending', 'In Progress', NULL),

(10, 4, 'Meera Iyer', 'meera@example.com', '9000000010',
 'City Physiotherapy College', '2026-06-02', 2500, 2500, 'Paid', 'Completed', '2026-06-20'),

(11, 5, 'Rohan Das', 'rohan@example.com', '9000000011',
 'XYZ University', '2026-06-15', 2000, 2000, 'Paid', 'Completed', '2026-06-28'),

(12, 6, 'Kavya Singh', 'kavya@example.com', '9000000012',
 'ABC College', '2026-07-01', 1800, 0, 'Pending', 'Submitted', NULL),

(13, 1, 'Aditya Verma', 'aditya@example.com', '9000000013',
 'City Physiotherapy College', '2026-07-12', 1500, 1500, 'Paid', 'Completed', '2026-07-25'),

(14, 2, 'Pooja Nair', 'pooja@example.com', '9000000014',
 'XYZ University', '2026-07-28', 3000, 3000, 'Paid', 'Completed', '2026-08-12'),

(15, 3, 'Sanjay Rao', 'sanjay@example.com', '9000000015',
 'ABC College', '2026-08-10', 5000, 0, 'Failed', 'Rejected', NULL),

(16, 4, 'Ishita Shah', 'ishita@example.com', '9000000016',
 'City Physiotherapy College', '2026-08-25', 2500, 1250, 'Pending', 'In Progress', NULL),

(17, 5, 'Manish Kumar', 'manish@example.com', '9000000017',
 'XYZ University', '2026-09-08', 2000, 2000, 'Paid', 'Completed', '2026-09-20'),

(18, 6, 'Neha Joshi', 'neha@example.com', '9000000018',
 'ABC College', '2026-09-22', 1800, 1800, 'Paid', 'Completed', '2026-10-02'),

(19, 1, 'Varun Reddy', 'varun@example.com', '9000000019',
 'City Physiotherapy College', '2026-10-05', 1500, 0, 'Pending', 'Submitted', NULL),

(20, 2, 'Aditi Rao', 'aditi@example.com', '9000000020',
 'XYZ University', '2026-10-20', 3000, 3000, 'Paid', 'Completed', '2026-11-02'),

-- Non-registered customers

(NULL, 3, 'Ritika Sen', 'ritika@example.com', '9000000021',
 'Sunrise College', '2026-02-12', 5000, 5000, 'Paid', 'Completed', '2026-03-01'),

(NULL, 4, 'Nikhil Joshi', 'nikhil@example.com', '9000000022',
 'Greenfield University', '2026-04-15', 2500, 0, 'Pending', 'Submitted', NULL),

(NULL, 5, 'Sanjana Das', 'sanjana@example.com', '9000000023',
 'Sunrise College', '2026-06-18', 2000, 2000, 'Paid', 'Completed', '2026-07-01'),

(NULL, 6, 'Harish Verma', 'harish@example.com', '9000000024',
 'Greenfield University', '2026-08-12', 1800, 900, 'Pending', 'In Progress', NULL),

(NULL, 1, 'Tanya Shah', 'tanya@example.com', '9000000025',
 'Sunrise College', '2026-11-10', 1500, 1500, 'Paid', 'Approved', NULL);
 
 
 #JOIN of research_services & reseacrh_requests
 SELECT
    r.request_id,
    r.customer_name,
    rs.service_name,
    r.quoted_fee,
    r.actual_amount_paid,
    r.payment_status,
    r.request_status
FROM Research_Requests r
JOIN Research_Services rs
    ON r.service_id = rs.service_id
ORDER BY r.request_id;






# COUNTING THE NUMBER OF RECORDS IN EACH OF THE 12 TABLES
SELECT 'Users' AS table_name, COUNT(*) AS total_records FROM Users
UNION ALL
SELECT 'Platforms', COUNT(*) FROM Platforms
UNION ALL
SELECT 'User_Platform_Accounts', COUNT(*) FROM User_Platform_Accounts
UNION ALL
SELECT 'Instructors', COUNT(*) FROM Instructors
UNION ALL
SELECT 'Courses', COUNT(*) FROM Courses
UNION ALL
SELECT 'Course_Packages', COUNT(*) FROM Course_Packages
UNION ALL
SELECT 'Course_Enrollments', COUNT(*) FROM Course_Enrollments
UNION ALL
SELECT 'Contact_Inquiries', COUNT(*) FROM Contact_Inquiries
UNION ALL
SELECT 'Grow_Plans', COUNT(*) FROM Grow_Plans
UNION ALL
SELECT 'Grow_Subscriptions', COUNT(*) FROM Grow_Subscriptions
UNION ALL
SELECT 'Research_Services', COUNT(*) FROM Research_Services
UNION ALL
SELECT 'Research_Requests', COUNT(*) FROM Research_Requests;