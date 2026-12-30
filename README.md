
# 🏥 Healthcare Analytics | SQL Project

### Transforming Healthcare Data into Meaningful Insights

<br/>

<p align="center">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=27&duration=3000&pause=1000&color=0D9488&center=true&vCenter=true&width=800&lines=%F0%9F%8F%A5+Healthcare+Analytics+SQL+Project;%F0%9F%93%8A+Exploring+Healthcare+Data+with+MySQL;%F0%9F%92%A1+Turning+Data+into+Meaningful+Insights" alt="Typing SVG" />
</p>

## 📌 About the Project

Healthcare organisations generate large amounts of data related to patients, doctors, appointments, billing, and medical services.

This project explores how **SQL can turn structured healthcare data into meaningful information** through database management, data retrieval, aggregation, and advanced analytical queries.

Using MySQL, I worked with a relational healthcare database to explore patient information, doctor activity, department revenue, payment patterns, and patient spending.

The project focuses on applying SQL concepts to practical healthcare-related analytical scenarios.

## 🎯 Project Objectives

- Explore and manage a relational healthcare database.
- Analyse patient and doctor-related information.
- Examine appointment and department-level activity.
- Understand billing and payment patterns.
- Identify revenue trends across departments and patients.
- Apply advanced SQL techniques to solve analytical problems.

---

## 🗄️ Database Overview

The main database consists of **6 interconnected tables**, representing different areas of healthcare operations.

| Database Table | Purpose |
| :--- | :--- |
| `patients` | Patient details and demographic information |
| `doctors` | Doctor profiles, experience, and department details |
| `departments` | Healthcare department information |
| `appointments` | Patient appointments and doctor relationships |
| `bills` | Billing, payment status, discounts, and net amounts |
| `medications` | Medication details associated with doctors |

These tables are connected through primary keys and foreign keys to maintain relational integrity.

---

## 🗺️ Entity Relationship Diagram

The following ER diagram illustrates the database structure, including the six tables, their primary keys, foreign keys, and relationships.

<p align="center">
  <img src="Healthcare_ER_Diagram.png" alt="Healthcare Analytics Database Entity Relationship Diagram" width="900"/>
</p>

---

## 📊 Analysis & Key Areas

The project covers multiple analytical areas using SQL.

### 👥 01. Patient Analysis

- Retrieve patient records based on city.
- Explore patient details and demographic information.
- Identify patients based on their total paid amount.

### 🩺 02. Doctor & Appointment Analysis

- Identify active doctors with more than 10 years of experience.
- Calculate unique patients treated by each doctor.
- Find doctors who have handled more than 8 appointments.

### 💳 03. Billing & Revenue Analysis

- Analyse paid bills across different payment modes.
- Calculate total net revenue by payment mode.
- Identify the top 5 revenue-generating departments.
- Find the top 5 patients based on total paid amounts.
- Review and update discounts for pending bills.

### 💊 04. Medication Analysis

- Retrieve medications prescribed by doctors belonging to departments containing 'ology' in their names.

### 📈 05. Advanced SQL Analysis

- Rank the top 3 earning patients within each city.
- Create a doctor revenue view using paid billing records.
- Implement a trigger to automatically assign discounts when a new bill has a NULL discount.

---

## ⚙️ SQL Concepts Applied

This project demonstrates the practical use of several SQL concepts:

| Category | Concepts |
| :--- | :--- |
| Data Retrieval | SELECT, WHERE, DISTINCT, ORDER BY, LIMIT |
| Filtering | AND, LIKE |
| Aggregation | COUNT(), SUM(), GROUP BY |
| Joins | INNER JOIN, LEFT JOIN |
| String Functions | CONCAT() |
| Advanced SQL | CTEs, Window Functions |
| Ranking | DENSE_RANK() |
| Database Objects | Views, Triggers |
| Data Modification | UPDATE |
| Database Design | Primary Keys, Foreign Keys, Constraints, Indexes |

---

## 🧰 Tools & Technologies

<p align="center">
  <img src="https://img.shields.io/badge/MySQL-Database-4479A1?style=flat-square&logo=mysql&logoColor=white" alt="MySQL" />
  <img src="https://img.shields.io/badge/SQL-Query%20Language-0F766E?style=flat-square" alt="SQL" />
  <img src="https://img.shields.io/badge/VS%20Code-Code%20Editor-007ACC?style=flat-square&logo=visualstudiocode&logoColor=white" alt="VS Code" />
  <img src="https://img.shields.io/badge/GitHub-Version%20Control-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub" />
</p>

- **MySQL:** Database creation, management, and query execution.
- **Visual Studio Code:** SQL code organisation and editing.
- **GitHub:** Project documentation and version control.

---

## 📁 Repository Structure

The repository is organised into separate SQL files to make database setup, analytical queries, and training practice easy to navigate.

```text
Healthcare-Analytics-SQL-Project/
│
├── Healthcare_ER_Diagram.png
│
├── Healthcare_Database_Setup.sql
│
├── Healthcare_Analytics_Queries.sql
│
├── Hospital_Training_Practice.sql
│
└── README.md
```

| File | Description |
| :--- | :--- |
| `Healthcare_ER_Diagram.png` | Visual representation of the healthcare database structure and table relationships. |
| `Healthcare_Database_Setup.sql` | Contains database creation, six table structures, constraints, indexes, and sample datasets. |
| `Healthcare_Analytics_Queries.sql` | Contains Q1–Q11 healthcare analysis queries covering patients, doctors, appointments, billing, revenue, and advanced SQL concepts. |
| `Hospital_Training_Practice.sql` | Contains Q12 training practice with a separate database, two tables, sample records, and an INNER JOIN query. |
| `README.md` | Project overview, objectives, database documentation, and execution instructions. |

---

## ▶️ How to Run the Project

1. Install MySQL on your system.
2. Clone or download this repository.
3. Open the SQL files in MySQL Workbench or another compatible MySQL client.
4. Execute `Healthcare_Database_Setup.sql` first to create and populate the main healthcare database.
5. Execute `Healthcare_Analytics_Queries.sql` to perform the Q1–Q11 analytical queries.
6. Execute `Hospital_Training_Practice.sql` separately to explore the Q12 training exercise.

**Important:** The database setup script includes a database drop statement before database creation. Review this statement carefully to avoid deleting an existing database with the same name.

The pending-bill discount update in the analytics queries should not be repeatedly executed on the same records, as it increases the existing discount by 5% each time.

---

## 📚 Learning & Project Takeaways

Through this project, I practised working with relational databases and applying SQL to different analytical scenarios.

Key areas of learning included:

- Understanding relationships between multiple database tables.
- Writing queries involving multiple joins and aggregate functions.
- Using CTEs and window functions for advanced analysis.
- Creating views and triggers.
- Working with data modification queries.
- Organising SQL scripts into a structured project.

---

## 👨‍💻 About This Project

This is a personal SQL analytics project created to practise and strengthen practical MySQL skills through healthcare-related data analysis.

The project uses sample data for educational and analytical purposes. It does not contain real patient information and is not intended for clinical decision-making.

---

<p align="center">
  <b>Healthcare Analytics SQL Project</b><br/>
  Exploring Data. Understanding Patterns. Applying SQL.
</p>

<p align="center">
  <b> 👨‍💻 Created by Aditya Gupta</b><br/>
  <a href="https://github.com/aadityagupta0907">GitHub Profile</a>
</p>
