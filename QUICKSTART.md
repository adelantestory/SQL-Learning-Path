# Quick Start Guide - SQL Learning Labs

## For Instructors: Deploy in 15 Minutes

### Step 1: Deploy Infrastructure (5 minutes)
```bash
cd sql-lab-setup
chmod +x deploy.sh
./deploy.sh
```
Enter SQL admin password when prompted.

### Step 2: Configure Database (5 minutes)
1. Connect to Azure SQL Database using Azure Data Studio
2. Run `scripts/setup-student-schemas.sql` (creates tables and data)
3. Edit `scripts/create-student-logins.sql` (change passwords)
4. Run modified script on `master` database first, then on `students-lab-db`

### Step 3: Distribute Materials (5 minutes)
1. Create GitHub repository with notebooks
2. Fill in `student-credentials-template.md` with student names and passwords
3. Share credentials securely with students
4. Share repository URL

**Done!** Students can now start Lab 01.

---

## For Students: Get Started in 10 Minutes

### Step 1: Install Tools (5 minutes)
- Install [VS Code](https://code.visualstudio.com/)
- Install VS Code extensions:
  - SQL Server (mssql)
  - Jupyter
  - SQL Notebook

### Step 2: Clone Repository (2 minutes)
```bash
git clone <your-repo-url>
cd sql-learning-labs
git checkout -b student/<your-name>
```

### Step 3: Connect to Database (3 minutes)
1. Open `Lab-01-SELECT-Basics.ipynb` in VS Code
2. Select SQL kernel
3. Configure connection with your credentials
4. Run first cell to verify connection

**Start Learning!** Begin with Lab 01 exercises.

---

## Troubleshooting

### Can't connect to database?
- Check your credentials
- Verify you're using the correct server name
- Ensure firewall allows your IP address

### Permission errors?
- Make sure you're using your schema name (e.g., `student1.Customers`)
- Verify you're logged in as the correct user

### Notebooks won't run?
- Restart VS Code
- Select the SQL kernel again
- Check extension is installed

---

## What You Get

**5 Student Schemas** - Isolated workspaces with:
- Customers table (10 sample customers)
- Products table (10 sample products)
- Orders table (8 sample orders)
- OrderDetails table (13 order items)

**2 Interactive Labs**:
- Lab 01: SELECT, WHERE, ORDER BY, DISTINCT
- Lab 02: Aggregates, GROUP BY, HAVING

**Complete Documentation**:
- Student README with full setup guide
- Instructor guide with deployment details
- Sample queries and exercises

**Infrastructure**:
- Azure SQL Database (Basic tier, ~$5/month)
- GitHub repository for version control
- Jupyter notebooks for interactive learning

---

## Cost Estimate

**Monthly**: ~$5-10 total for all 5 students  
**Per Student**: ~$1-2/month

Stop/start database to reduce costs:
```bash
# Pause when not in use
az sql db pause --resource-group rg-sql-labs \
  --server <your-server> --name students-lab-db

# Resume before class
az sql db resume --resource-group rg-sql-labs \
  --server <your-server> --name students-lab-db
```

---

## Next Steps

### For Instructors:
1. Review Lab 01 and Lab 02 content
2. Customize exercises if needed
3. Create Lab 03 for JOINs
4. Set up GitHub Classroom (optional)
5. Schedule database pause/resume (optional)

### For Students:
1. Complete Lab 01 exercises
2. Commit your work to GitHub
3. Move on to Lab 02
4. Practice with challenge problems
5. Build your SQL portfolio

---

**Questions?** Check the full documentation in README.md and INSTRUCTOR_GUIDE.md
