# SQL Learning Labs - Azure SQL Database

Interactive SQL learning labs using Jupyter notebooks and Azure SQL Database.

## 📚 Overview

This repository contains hands-on SQL labs designed for students to learn database fundamentals using:
- **Azure SQL Database** for cloud-based practice environment
- **SQL Jupyter Notebooks** for interactive learning and exercises
- **GitHub** for version control and progress tracking

## 🎯 Learning Path

### Lab 01: Introduction to SELECT Statements
- Basic SELECT queries
- Filtering with WHERE
- Sorting with ORDER BY
- Using DISTINCT

### Lab 02: Aggregate Functions and GROUP BY
- COUNT, SUM, AVG, MAX, MIN
- Grouping data with GROUP BY
- Filtering groups with HAVING
- Analytical queries

### Lab 03: JOINs and Multi-Table Queries *(Coming Soon)*
- INNER JOIN
- LEFT/RIGHT/FULL OUTER JOIN
- Self joins
- Multiple table joins

### Lab 04: Subqueries and CTEs *(Coming Soon)*
- Subqueries in SELECT, WHERE, FROM
- Common Table Expressions (CTEs)
- Recursive queries

### Lab 05: Data Modification *(Coming Soon)*
- INSERT, UPDATE, DELETE
- Transactions
- Constraints

## 🏗️ Database Schema

You'll work with an e-commerce database containing:

**Customers**
- CustomerID (PK)
- FirstName, LastName
- Email, Phone
- City, State, ZipCode

**Products**
- ProductID (PK)
- ProductName
- Category
- Price
- StockQuantity

**Orders**
- OrderID (PK)
- CustomerID (FK)
- OrderDate
- TotalAmount
- Status

**OrderDetails**
- OrderDetailID (PK)
- OrderID (FK)
- ProductID (FK)
- Quantity
- UnitPrice

## 🚀 Student Setup Guide

### Prerequisites
- Git installed on your computer
- [Visual Studio Code](https://code.visualstudio.com/) or [Azure Data Studio](https://docs.microsoft.com/sql/azure-data-studio/download)
- SQL kernel extension for Jupyter notebooks

### Step 1: Install Tools

#### Option A: Visual Studio Code (Recommended)
1. Download and install [VS Code](https://code.visualstudio.com/)
2. Install these extensions:
   - **SQL Server (mssql)** by Microsoft
   - **Jupyter** by Microsoft
   - **SQL Notebook** by Microsoft

#### Option B: Azure Data Studio
1. Download [Azure Data Studio](https://docs.microsoft.com/sql/azure-data-studio/download)
2. Built-in SQL notebook support

### Step 2: Clone the Repository

```bash
# Clone this repository
git clone <your-repo-url>
cd sql-learning-labs

# Create your own branch
git checkout -b student/<your-name>
```

### Step 3: Configure Database Connection

You'll receive connection credentials from your instructor:
- **Server**: `your-server.database.windows.net`
- **Database**: `students-lab-db`
- **Username**: `student1` (or your assigned username)
- **Password**: Provided separately

#### VS Code Connection Setup

1. Open a notebook (e.g., `Lab-01-SELECT-Basics.ipynb`)
2. Click on kernel selector in top-right
3. Select "SQL" kernel
4. Configure connection when prompted:
   - Server: `your-server.database.windows.net`
   - Database: `students-lab-db`
   - Authentication: SQL Login
   - Username: Your assigned username
   - Password: Your password

#### Azure Data Studio Connection Setup

1. File → New Notebook
2. Change kernel to "SQL"
3. Click "Attach to" → "Change Connection"
4. Enter connection details

### Step 4: Verify Connection

Run this query in the first cell of any notebook:

```sql
SELECT DB_NAME() AS CurrentDatabase, 
       SCHEMA_NAME() AS DefaultSchema,
       USER_NAME() AS CurrentUser;
```

You should see:
- Database: `students-lab-db`
- Schema: `student1` (or your schema)
- User: Your username

### Step 5: Start Learning!

1. Open `Lab-01-SELECT-Basics.ipynb`
2. Read the instructions in each cell
3. Complete the exercises
4. Run queries by clicking the "play" button or pressing `Shift+Enter`

## 📝 Working on Labs

### Running SQL Cells

1. Click on a SQL code cell
2. Press `Shift+Enter` to execute
3. Results appear below the cell

### Completing Exercises

1. Read the exercise description
2. Write your SQL query in the code cell
3. Execute and verify results
4. Move to the next exercise

### Saving Your Work

```bash
# Stage your changes
git add notebooks/

# Commit with a descriptive message
git commit -m "Completed Lab 01 exercises"

# Push to your branch
git push origin student/<your-name>
```

## 🔍 Tips for Success

### SQL Best Practices
- Always start with the connection verification cell
- Use your assigned schema name in all queries (e.g., `student1.Customers`)
- Test queries with small datasets first
- Comment your code to explain your approach
- Format SQL for readability (indentation, line breaks)

### Troubleshooting

**Cannot connect to database**
- Verify your credentials
- Check if you're on a network that blocks Azure connections
- Ensure firewall rules allow your IP

**Permission denied errors**
- You can only access your assigned schema
- Use `studentX.TableName` format (where X is your number)

**Query returns no results**
- Check schema name is correct
- Verify table names are spelled correctly
- Review WHERE conditions

## 📊 Progress Tracking

Your instructor can monitor your progress through:
- Git commit history
- Completed notebook cells
- Query execution in Azure SQL Database logs

## 🎓 Additional Resources

- [SQL Server Documentation](https://docs.microsoft.com/sql/)
- [T-SQL Reference](https://docs.microsoft.com/sql/t-sql/)
- [Azure SQL Database Documentation](https://docs.microsoft.com/azure/azure-sql/)
- [W3Schools SQL Tutorial](https://www.w3schools.com/sql/)

## 🤝 Getting Help

- Review the notebook instructions carefully
- Check the example queries provided
- Ask your instructor during lab sessions
- Collaborate with classmates (but write your own queries!)

## 📜 Academic Integrity

- Complete all exercises individually
- You may discuss concepts with classmates
- Do not copy queries directly from others
- Understand every query you submit

## 🏆 Completion Criteria

To complete each lab:
- ✅ Execute all example queries successfully
- ✅ Complete all exercises
- ✅ Solve all challenge problems
- ✅ Commit your work to GitHub
- ✅ Pass any automated tests (if provided)

---

**Happy Learning! 🚀**

For questions or issues, contact your instructor.
