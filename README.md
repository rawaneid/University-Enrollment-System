# 🎓 University Enrollment System

A database project developed using **Oracle Database 21c** and **SQL/PLSQL** as part of the Database 2 course at the Faculty of Computers and Artificial Intelligence.

## 📌 Project Overview

The University Enrollment System is designed to manage students, courses, and course enrollments.

The project demonstrates relational database design, database programming, user management, access control, and transaction concurrency.

## 🛠️ Technologies Used

- Oracle Database 21c
- SQL
- PL/SQL
- Oracle SQL Developer
- Git & GitHub

## 🗄️ Database Structure

The system consists of three main tables:

| Table | Description |
|---|---|
| `Students` | Stores student information. |
| `Courses` | Stores course details, departments, credits, and capacity. |
| `Enrollments` | Stores student enrollment records, grades, and enrollment status. |

### Relationships

- One student can have multiple enrollments.
- One course can have multiple enrollments.
- Each enrollment belongs to one student and one course.

## ⚙️ Project Features

- Database users and role management.
- System and object privileges.
- `ADMIN OPTION` and `GRANT OPTION`.
- Relational tables and constraints.
- Sequences and data manipulation.
- PL/SQL functions.
- Stored procedures.
- Views and JOIN queries.
- Database triggers.
- Transaction concurrency demonstrations:
  - Blocking
  - Deadlocks
- Data dictionary privilege verification.

## 📂 Project Structure

```text
University-Enrollment-System/
│
├── SQL/
│   ├── 01_DBA_Setup.sql
│   ├── 02_Manager_Users.sql
│   ├── 03_User1_User2_Access.sql
│   ├── 04_Create_Tables.sql
│   ├── 05_Insert_Reference_Data.sql
│   ├── 06_Insert_Enrollments_Data.sql
│   ├── 07_Functions.sql
│   ├── 08_Stored_Procedure.sql
│   ├── 09_Additional_Join.sql
│   ├── 10_Views.sql
│   ├── 11_Blocking_Demo.sql
│   ├── 12_Deadlock_Demo.sql
│   ├── 13_Trigger.sql
│   └── 14_Privileges_Verification.sql
│
├── Screenshots/
│
├── Documentation/
│
└── README.md
```

## 🔑 SQL Files & Execution Connections

Each SQL file should be executed using the corresponding database connection in Oracle SQL Developer.

| File Name | Connection |
|---|---|
| `01_DBA_Setup.sql` | `SYS` |
| `02_Manager_Users.sql` | `MANAGER_USER` |
| `03_User1_User2_Access.sql` | `USER1` |
| `04_Create_Tables.sql` | `USER1` |
| `05_Insert_Reference_Data.sql` | `USER1` |
| `06_Insert_Enrollments_Data.sql` | `USER2` |
| `07_Functions.sql` | `USER1` |
| `08_Stored_Procedure.sql` | `USER1` |
| `09_Additional_Join.sql` | `USER1` |
| `10_Views.sql` | `USER1` |
| `11_Blocking_Demo.sql` | `USER1` & `USER2` |
| `12_Deadlock_Demo.sql` | `USER1` & `USER2` |
| `13_Trigger.sql` | `USER1` |
| `14_Privileges_Verification.sql` | `SYS` |

**Note:** Blocking and deadlock demonstrations
