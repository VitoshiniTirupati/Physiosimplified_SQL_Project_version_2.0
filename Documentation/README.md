# PhysioSimplified 2.0 – Integrated Learning, Subscription & Research Management Database

## Project Overview

PhysioSimplified 2.0 is a relational database project designed using MySQL 8.0 to represent the data management requirements of an integrated learning, subscription, and research services platform.

The project models three major business areas:

- **Learn:** Course management, instructors, packages, student enrollments, and contact inquiries.
- **Grow:** Subscription plans, user subscriptions, renewals, and payment tracking.
- **Research:** Research services, customer requests, quoted fees, and payment tracking.

## Technologies Used

- MySQL 8.0
- MySQL Workbench
- SQL

## Database Design

The database consists of 12 relational tables:

| Module | Tables |
|---|---|
| Common | Users, Platforms, User_Platform_Accounts |
| Learn | Instructors, Courses, Course_Packages, Course_Enrollments, Contact_Inquiries |
| Grow | Grow_Plans, Grow_Subscriptions |
| Research | Research_Services, Research_Requests |

The database uses primary keys, foreign keys, unique constraints, check constraints, and relationships to maintain data integrity.

## Key Features

- Centralised user management across multiple platforms.
- Course and instructor management.
- Multiple packages for individual courses.
- Course enrollment and payment tracking.
- Grow subscription and renewal history.
- Research service and customer request management.
- Tracking of quoted fees and actual payments.
- Support for registered and non-registered research customers.
- Revenue and business performance analysis.

## SQL Analysis

Developed and executed 40 SQL queries covering:

1. User and platform registration analysis.
2. Course and enrollment analysis.
3. Package popularity and course revenue.
4. Subscription trends and plan performance.
5. Research service demand and payment analysis.
6. Overall revenue and monthly revenue trends.
7. Payment status analysis.
8. Top customer analysis.
9. Ranking and latest subscription analysis.

SQL concepts used include:
- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Aggregate functions
- Subqueries
- UNION ALL
- CASE statements
- Date functions
- Window functions such as ROW_NUMBER() and DENSE_RANK()

## Project Structure

```text
PhysioSimplified_SQL_Project/
│
├── 01_Database/
│   ├── 01_Create_Tables.sql
│   └── 02_Insert_Sample_Data.sql
│
├── 02_SQL_Analysis/
│   └── 03_Business_Analysis_Queries.sql
│
└── 03_Documentation/
    ├── ER_Diagram.png
    └── README.md
```

## How to Run the Project

1. Install MySQL 8.0 and open MySQL Workbench.
2. Execute `01_Create_Tables.sql` to create the database tables.
3. Select the `physiosimplified_v2` database.
4. Execute `02_Insert_Sample_Data.sql` to populate the tables.
5. Execute `03_Business_Analysis_Queries.sql` to perform business analysis.

## ER Diagram

The Entity Relationship Diagram (ERD) representing the database structure and table relationships is available in the `03_Documentation` folder.

## Sample Data

The project uses fictional sample data created for database design, testing, and SQL analysis purposes.

## Disclaimer

This is an independent database design and SQL analysis project based on publicly observable platform workflows. It is not affiliated with, endorsed by, or connected to the actual PhysioSimplified organisation or its internal systems. The database schema and sample data are independently designed for educational purposes.
