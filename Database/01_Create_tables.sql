CREATE DATABASE physiosimplified_v2;

USE physiosimplified_v2;

SHOW DATABASES;
SELECT DATABASE();
SELECT * FROM users;
SELECT * FROM platforms;

USE physiosimplified_v2;

#CREATING ALL THE NECESSARY TABLES - 12 TABLES
#1.USERS TABLE
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(15),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);


#2.PLATFORM TABLE
CREATE TABLE Platforms (
    platform_id INT AUTO_INCREMENT PRIMARY KEY,
    platform_name VARCHAR(50) NOT NULL UNIQUE
);

#INSERTING VALUES INTO PLATFORM - LEARN & GROW 
INSERT INTO Platforms (platform_name) VALUES ('Learn'), ('Grow');


# 3.USER_PLATFORM_ACCOUNTS
CREATE TABLE User_Platform_Accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    platform_id INT NOT NULL,
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_account_user
        FOREIGN KEY (user_id)
        REFERENCES Users(user_id),

    CONSTRAINT fk_account_platform
        FOREIGN KEY (platform_id)
        REFERENCES Platforms(platform_id),

    CONSTRAINT uq_user_platform
        UNIQUE (user_id, platform_id) #To avoid user registering into the same platform twice
);

SHOW TABLES;
SELECT * FROM Platforms;
DESCRIBE Users;
DESCRIBE User_Platform_Accounts;

# 4.INSTRUCTORS
CREATE TABLE Instructors (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    instructor_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE
);

# 5.COURSES
CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    instructor_id INT NOT NULL,
    course_name VARCHAR(150) NOT NULL,
    description TEXT,

    CONSTRAINT fk_course_instructor
        FOREIGN KEY (instructor_id)
        REFERENCES Instructors(instructor_id)
);

# 6.COURSE_PACKAGES
CREATE TABLE Course_Packages (
    package_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    package_name VARCHAR(100) NOT NULL,
    package_description TEXT,
    price DECIMAL(10,2) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,

    CONSTRAINT fk_package_course
        FOREIGN KEY (course_id)
        REFERENCES Courses(course_id),

    CONSTRAINT unq_course_package
        UNIQUE (course_id, package_name),

    CONSTRAINT check_package_price
        CHECK (price >= 0)
);

# 7.COURSE_ENROLLMENTS
CREATE TABLE Course_Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    package_id INT NOT NULL,
    enrollment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    amount_paid DECIMAL(10,2) NOT NULL DEFAULT 0,
    payment_status VARCHAR(20) NOT NULL,

    CONSTRAINT fk_enrollment_user
        FOREIGN KEY (user_id)
        REFERENCES Users(user_id),

    CONSTRAINT fk_enrollment_package
        FOREIGN KEY (package_id)
        REFERENCES Course_Packages(package_id),

    CONSTRAINT chk_enrollment_amount
        CHECK (amount_paid >= 0),

    CONSTRAINT chk_enrollment_payment_status
        CHECK (payment_status IN ('Paid', 'Pending', 'Failed', 'Refunded'))
);

# 8.CONTACT_ENQUIRES
CREATE TABLE Contact_Inquiries (
    inquiry_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    first_name VARCHAR(75) NOT NULL,
    last_name VARCHAR(75) NOT NULL,
    email VARCHAR(150) NOT NULL,
    whatsapp_number VARCHAR(15),
    discovery_source VARCHAR(100),
    institution VARCHAR(150),
    academic_year VARCHAR(30),
    message TEXT NOT NULL,
    submitted_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_inquiry_user
        FOREIGN KEY (user_id)
        REFERENCES Users(user_id)
);

# 9.GROW_PLANS
CREATE TABLE Grow_Plans (
    plan_id INT AUTO_INCREMENT PRIMARY KEY,
    plan_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    duration_days INT,
    is_active BOOLEAN DEFAULT TRUE,

    CONSTRAINT chk_grow_plan_price
        CHECK (price >= 0),

    CONSTRAINT chk_grow_plan_duration
        CHECK (duration_days IS NULL OR duration_days > 0)
);


# 10.GROW_SUBSCRIPTIONS
CREATE TABLE Grow_Subscriptions (
    subscription_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    plan_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    amount_paid DECIMAL(10,2) NOT NULL DEFAULT 0,
    subscription_status VARCHAR(20) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,

    CONSTRAINT fk_subscription_user
        FOREIGN KEY (user_id)
        REFERENCES Users(user_id),

    CONSTRAINT fk_subscription_plan
        FOREIGN KEY (plan_id)
        REFERENCES Grow_Plans(plan_id),

    CONSTRAINT chk_subscription_amount
        CHECK (amount_paid >= 0),

    CONSTRAINT chk_subscription_status
        CHECK (subscription_status IN ('Active', 'Expired', 'Cancelled')),

    CONSTRAINT chk_subscription_payment
        CHECK (payment_status IN ('Paid', 'Pending', 'Failed', 'Refunded')),

    CONSTRAINT chk_subscription_dates
        CHECK (end_date IS NULL OR end_date >= start_date)
);


# 11.RESEARCH SERVICES
CREATE TABLE Research_Services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    current_price DECIMAL(10,2) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,

    CONSTRAINT chk_research_service_price
        CHECK (current_price >= 0)
);


# 12. RESEARCH REQUESTS
CREATE TABLE Research_Requests (
    request_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NULL,		#any outside user can also access the request without registering, that's why user id can be null
    service_id INT NOT NULL,
    customer_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL,
    whatsapp_number VARCHAR(15),
    institution VARCHAR(150),
    request_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    quoted_fee DECIMAL(10,2) NOT NULL,
    actual_amount_paid DECIMAL(10,2) NOT NULL DEFAULT 0,
    payment_status VARCHAR(20) NOT NULL,
    request_status VARCHAR(30) NOT NULL DEFAULT 'Submitted',
    completed_date DATE,

    CONSTRAINT fk_request_user
        FOREIGN KEY (user_id)
        REFERENCES Users(user_id),

    CONSTRAINT fk_request_service
        FOREIGN KEY (service_id)
        REFERENCES Research_Services(service_id),

    CONSTRAINT chk_research_quoted_fee
        CHECK (quoted_fee >= 0),

    CONSTRAINT chk_research_actual_paid
        CHECK (actual_amount_paid >= 0),

    CONSTRAINT chk_research_payment_status
        CHECK (payment_status IN ('Paid', 'Pending', 'Failed', 'Refunded')),

    CONSTRAINT chk_research_request_status
        CHECK (request_status IN ('Submitted','Approved','In Progress','Completed','Rejected','Cancelled'))
);

SHOW TABLES;
