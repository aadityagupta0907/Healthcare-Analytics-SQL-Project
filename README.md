# 🏥 Healthcare Analytics | SQL Project

### Transforming Healthcare Data into Meaningful Insights
<br/>
<br/>


<p align="center">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=24&duration=3000&pause=1000&color=0D9488&center=true&vCenter=true&width=750&lines=%F0%9F%8F%A5+Healthcare+Analytics+SQL+Project;%F0%9F%93%8A+Exploring+Healthcare+Data+with+MySQL;%F0%9F%92%A1+Turning+Data+into+Meaningful+Insights" alt="Typing SVG" />
</p>

<br/>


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
|:---|:---|
| `patients` | Patient details and demographic information |
| `doctors` | Doctor profiles, experience, and department details |
| `departments` | Healthcare department information |
| `appointments` | Patient appointments and doctor relationships |
| `bills` | Billing, payment status, discounts, and net amounts |
| `medications` | Medication details associated with doctors |

These tables are connected through primary keys and foreign keys to maintain relational integrity.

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
|:---|:---|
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

<p>
  <img src="https://img.shields.io/badge/MySQL-Database-4479A1?style=flat-square&logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/SQL-Query%20Language-0F766E?style=flat-square" />
  <img src="https://img.shields.io/badge/VS%20Code-Code%20Editor-007ACC?style=flat-square&logo=visualstudiocode&logoColor=white" />
  <img src="https://img.shields.io/badge/GitHub-Version%20Control-181717?style=flat-square&logo=github&logoColor=white" />
</p>

- **MySQL:** Database creation, management, and query execution.
- **Visual Studio Code:** SQL code organisation and editing.
- **GitHub:** Project documentation and version control.

---

## 📁 Repository Structure

```text
Healthcare-Analytics-SQL-Project/
│
├── Healthcare_Analytics_Project.sql
│
├── Hospital_Training_Practice.sql
│
└── README.md
```

| File | Description |
|:---|:---|
| `Healthcare_Analytics_Project.sql` | Main database setup, sample data, and healthcare analysis queries. |
| `Hospital_Training_Practice.sql` | Separate SQL practice exercises using a training database. |
| `README.md` | Project overview and documentation. |

---

## ▶️ How to Run the Project

1. Install MySQL on your system.
2. Clone or download this repository.
3. Open the main SQL file in MySQL Workbench or another compatible MySQL client.
4. Review the database setup statements before execution.
5. Execute the SQL script to create and populate the database.
6. Run the analysis queries to explore the healthcare data.

**Important:** The main SQL script includes a database drop statement before database creation. Review this statement carefully to avoid deleting an existing database with the same name. The pending-bill discount update should also not be repeatedly executed on the same records.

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
  <b>Created by Aditya Gupta</b><br/>
  <a href="https://github.com/aadityagupta0907">GitHub Profile</a>
</p>
