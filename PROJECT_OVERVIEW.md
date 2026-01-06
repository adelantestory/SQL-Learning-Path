# SQL Learning Labs - Complete Setup Package

## 📦 What's Included

This package contains everything you need to set up interactive SQL learning labs using Azure SQL Database and Jupyter notebooks for 5 students.

### Documentation
- **README.md** - Student guide with complete setup instructions
- **INSTRUCTOR_GUIDE.md** - Detailed deployment and management guide
- **QUICKSTART.md** - 15-minute quick start for instructors
- **student-credentials-template.md** - Template for distributing student credentials

### Infrastructure as Code
- **bicep/sql-lab.bicep** - Azure Bicep template for SQL Database deployment
- **deploy.sh** - Automated deployment script

### Database Setup Scripts
- **scripts/setup-student-schemas.sql** - Creates 5 student schemas with sample data
- **scripts/create-student-logins.sql** - Creates student logins and permissions

### Learning Materials
- **notebooks/Lab-01-SELECT-Basics.ipynb** - Introduction to SELECT, WHERE, ORDER BY
- **notebooks/Lab-02-Aggregates-GroupBy.ipynb** - Aggregate functions and GROUP BY
- **notebooks/Lab-03-JOINs.ipynb** - JOINs and multi-table queries

### Configuration
- **.gitignore** - Pre-configured for security and best practices

---

## 🚀 Quick Deployment Steps

### For Instructors

**Step 1: Deploy Azure Infrastructure (5 min)**
```bash
cd sql-lab-setup
./deploy.sh
```

**Step 2: Configure Database (5 min)**
1. Connect to Azure SQL Database with admin credentials
2. Run `scripts/setup-student-schemas.sql`
3. Edit passwords in `scripts/create-student-logins.sql`
4. Run the modified script

**Step 3: Distribute to Students (5 min)**
1. Create GitHub repository
2. Push lab materials
3. Fill in student-credentials-template.md
4. Share credentials and repository URL

### For Students

**Step 1: Install Tools**
- VS Code + SQL extensions
- Git

**Step 2: Clone and Connect**
```bash
git clone <repo-url>
cd sql-learning-labs
```
Open Lab-01 notebook and configure connection

**Step 3: Start Learning!**
Complete exercises and commit your work

---

## 📊 Database Schema

Each student gets an isolated schema containing:

### Tables
- **Customers** (10 records) - Customer information
- **Products** (10 records) - Product catalog  
- **Orders** (8 records) - Customer orders
- **OrderDetails** (13 records) - Order line items

### Relationships
- Customers → Orders (one-to-many)
- Orders → OrderDetails (one-to-many)
- Products → OrderDetails (one-to-many)

---

## 🎓 Learning Path

### Lab 01: SELECT Basics (2 hours)
- Basic SELECT queries
- WHERE clause filtering
- ORDER BY sorting
- DISTINCT values
- **Exercises**: 6 guided + 3 challenges

### Lab 02: Aggregates & Grouping (2 hours)
- COUNT, SUM, AVG, MAX, MIN
- GROUP BY clause
- HAVING filters
- Analytical queries
- **Exercises**: 6 guided + 3 challenges

### Lab 03: JOINs (2-3 hours)
- INNER JOIN
- LEFT/RIGHT JOIN
- Multiple table joins
- Complex queries
- **Exercises**: 5 guided + 3 challenges

---

## 💰 Cost Breakdown

### Azure Resources
- **SQL Database (Basic tier)**: ~$5/month for all 5 students
- **Total Monthly Cost**: $5-10

### Cost Optimization
- Use serverless compute for auto-pause
- Schedule database shutdown during non-class hours
- Delete resources after course completion

### Sample Cost Management
```bash
# Pause database when not in use
az sql db pause --resource-group rg-sql-labs \
  --server <server> --name students-lab-db

# Resume before class
az sql db resume --resource-group rg-sql-labs \
  --server <server> --name students-lab-db
```

---

## 🔐 Security Features

### Student Isolation
- Separate schema per student
- No cross-student access
- CREATE TABLE rights only in own schema
- Cannot modify server settings

### Access Control
- SQL authentication with strong passwords
- Configurable firewall rules
- Connection encryption required
- Audit logging available

---

## 🛠️ Technical Stack

### Cloud Platform
- Azure SQL Database
- Basic tier (5 DTU)
- 2GB storage

### Development Tools
- VS Code with SQL extensions
- Azure Data Studio (alternative)
- Jupyter notebooks with SQL kernel

### Version Control
- Git for student work
- GitHub for repository hosting
- Optional: GitHub Classroom for automated grading

---

## 📚 File Structure

```
sql-lab-setup/
├── README.md                          # Student guide
├── INSTRUCTOR_GUIDE.md                # Deployment guide
├── QUICKSTART.md                      # Quick start guide
├── student-credentials-template.md    # Credentials template
├── .gitignore                         # Git configuration
├── deploy.sh                          # Deployment script
├── bicep/
│   └── sql-lab.bicep                 # Infrastructure template
├── scripts/
│   ├── setup-student-schemas.sql     # Schema setup
│   └── create-student-logins.sql     # Login creation
└── notebooks/
    ├── Lab-01-SELECT-Basics.ipynb    # Lab 1
    ├── Lab-02-Aggregates-GroupBy.ipynb  # Lab 2
    └── Lab-03-JOINs.ipynb            # Lab 3
```

---

## ✅ Checklist for Instructors

### Pre-Deployment
- [ ] Azure subscription with appropriate permissions
- [ ] Azure CLI installed and configured
- [ ] GitHub account created
- [ ] Student list prepared

### Deployment
- [ ] Run deploy.sh successfully
- [ ] Execute setup-student-schemas.sql
- [ ] Update and run create-student-logins.sql
- [ ] Test connection as student user
- [ ] Create GitHub repository
- [ ] Push lab materials

### Distribution
- [ ] Fill in student-credentials-template.md
- [ ] Share credentials securely
- [ ] Share repository URL
- [ ] Send setup instructions
- [ ] Schedule first lab session

### Ongoing
- [ ] Monitor database costs
- [ ] Track student progress via Git
- [ ] Review query activity logs
- [ ] Provide feedback on exercises
- [ ] Prepare additional labs

---

## 🎯 Learning Outcomes

After completing all labs, students will be able to:
- ✅ Write basic to intermediate SQL queries
- ✅ Filter and sort data effectively
- ✅ Use aggregate functions and grouping
- ✅ Join multiple tables
- ✅ Analyze data to answer business questions
- ✅ Use Git for version control
- ✅ Work with cloud databases

---

## 🔧 Customization Options

### Add More Students
1. Edit Bicep template to add student usernames
2. Update setup scripts for additional schemas
3. Create additional login accounts

### Add More Labs
1. Create new notebook files
2. Follow existing structure
3. Update README with lab description
4. Add sample data if needed

### Modify Sample Data
1. Edit setup-student-schemas.sql
2. Add new tables or records
3. Re-run schema setup script

### Change Database Tier
1. Update Bicep template SKU
2. Consider serverless for variable workloads
3. Monitor DTU usage and adjust

---

## 📞 Support and Resources

### Documentation
- [Azure SQL Documentation](https://docs.microsoft.com/azure/azure-sql/)
- [T-SQL Reference](https://docs.microsoft.com/sql/t-sql/)
- [Jupyter SQL Notebooks](https://docs.microsoft.com/sql/azure-data-studio/notebooks-guidance)

### Community
- [Stack Overflow SQL Tag](https://stackoverflow.com/questions/tagged/sql)
- [Azure SQL Community](https://techcommunity.microsoft.com/t5/azure-sql/ct-p/Azure-SQL)

### Tools
- [VS Code SQL Extension](https://marketplace.visualstudio.com/items?itemName=ms-mssql.mssql)
- [Azure Data Studio](https://docs.microsoft.com/sql/azure-data-studio/)

---

## 📝 License and Attribution

This learning lab package is designed for educational use. Feel free to modify and adapt for your teaching needs.

**Recommended Citation:**
```
SQL Learning Labs with Azure SQL Database and Jupyter Notebooks
Created for interactive database education
```

---

## 🙏 Acknowledgments

Built using:
- Microsoft Azure SQL Database
- Jupyter Notebooks
- Visual Studio Code
- Azure Bicep for Infrastructure as Code

---

**Ready to start?** See QUICKSTART.md for 15-minute deployment!

**Questions?** Check INSTRUCTOR_GUIDE.md for detailed information.

**For Students:** See README.md for complete setup instructions.
