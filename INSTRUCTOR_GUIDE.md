# Instructor Deployment Guide

Complete guide for setting up the SQL learning labs infrastructure.

## 📋 Prerequisites

- Azure subscription with appropriate permissions
- Azure CLI installed and configured
- Git and GitHub account for repository hosting
- SQL client (Azure Data Studio or SSMS)

## 🚀 Deployment Steps

### Step 1: Deploy Azure SQL Database

#### Option A: Using Azure CLI

```bash
# Make the deployment script executable
chmod +x deploy.sh

# Run deployment
./deploy.sh
```

This script will:
1. Create a resource group (`rg-sql-labs`)
2. Deploy Azure SQL Server
3. Create the database (`students-lab-db`)
4. Configure firewall rules
5. Output connection information

#### Option B: Using Azure Portal with Bicep

```bash
# Login to Azure
az login

# Create resource group
az group create --name rg-sql-labs --location eastus

# Deploy Bicep template
az deployment group create \
  --resource-group rg-sql-labs \
  --template-file bicep/sql-lab.bicep \
  --parameters administratorLogin=sqladmin \
               administratorPassword='YourSecurePassword123!'
```

### Step 2: Configure Database Schema

1. Connect to the database using Azure Data Studio or SSMS
   - Server: `<your-server>.database.windows.net`
   - Database: `students-lab-db`
   - Login: sqladmin
   - Password: Your admin password

2. Run the schema setup script:
   ```bash
   # In Azure Data Studio or SSMS, open and execute:
   scripts/setup-student-schemas.sql
   ```

   This creates:
   - 5 student schemas (student1-5)
   - Sample tables in each schema
   - Populated test data

### Step 3: Create Student Logins

1. **IMPORTANT**: Edit `scripts/create-student-logins.sql` first
   - Change the default passwords to secure ones
   - Save the passwords securely to share with students

2. Execute the script in two parts:
   - First: Connect to `master` database and run the login creation section
   - Second: Connect to `students-lab-db` and run the user/permissions section

3. Verify student access:
   ```sql
   -- Check users were created
   SELECT name, type_desc FROM sys.database_principals 
   WHERE name LIKE 'student%';
   
   -- Verify schema permissions
   SELECT 
       dp.name AS UserName,
       dp.type_desc,
       s.name AS SchemaName
   FROM sys.database_principals dp
   INNER JOIN sys.schemas s ON s.schema_id = dp.default_schema_id
   WHERE dp.name LIKE 'student%';
   ```

### Step 4: Distribute Student Credentials

Create a secure document for each student containing:

```
Student: [Name]
Username: student[X]
Password: [SecurePassword]

Connection Details:
Server: [your-server].database.windows.net
Database: students-lab-db
Authentication: SQL Server Authentication

Connection String:
Server=[your-server].database.windows.net;Database=students-lab-db;User Id=student[X];Password=[password];Encrypt=True;
```

**Security Recommendations:**
- Send credentials via secure channel (encrypted email, password manager)
- Require students to change passwords on first login (optional)
- Use Azure AD authentication in production environments

### Step 5: Set Up GitHub Repository

1. Create a new GitHub repository:
   ```bash
   gh repo create sql-learning-labs --public
   ```

2. Initialize repository with lab materials:
   ```bash
   # Copy notebooks and documentation
   cp -r notebooks/ ../sql-learning-labs/
   cp README.md ../sql-learning-labs/
   
   cd ../sql-learning-labs
   git add .
   git commit -m "Initial lab setup"
   git push origin main
   ```

3. **Optional**: Set up GitHub Classroom
   - Create an assignment for each lab
   - Students fork the repository
   - Automated grading via GitHub Actions

### Step 6: Test Student Environment

Before class, test the complete student workflow:

1. Create a test connection as `student1`
2. Open `Lab-01-SELECT-Basics.ipynb`
3. Execute all cells to verify:
   - Connection works
   - Schema access is correct
   - Sample data is present
   - Queries execute successfully

## 📊 Cost Management

### Current Configuration Costs (Approximate)
- **Azure SQL Database (Basic tier)**: ~$5/month
- **Total for 5 students**: ~$5-10/month

### Cost Optimization Tips

1. **Use serverless compute** for lower costs during inactive periods:
   ```bicep
   sku: {
     name: 'GP_S_Gen5'
     tier: 'GeneralPurpose'
     family: 'Gen5'
     capacity: 1
   }
   properties: {
     autoPauseDelay: 60  // Pause after 1 hour of inactivity
   }
   ```

2. **Schedule shutdown** during non-class hours:
   ```bash
   # Stop database
   az sql db pause --resource-group rg-sql-labs \
     --server your-server --name students-lab-db
   
   # Resume database
   az sql db resume --resource-group rg-sql-labs \
     --server your-server --name students-lab-db
   ```

3. **Set budget alerts** in Azure Portal:
   - Cost Management → Budgets
   - Set monthly budget alert at $20

### Cleanup After Course

```bash
# Delete entire resource group
az group delete --name rg-sql-labs --yes --no-wait
```

## 🔐 Security Best Practices

### Firewall Configuration

The default deployment allows all IPs for student access. For production:

1. Remove the "AllowAllIPs" rule
2. Add specific IP ranges:
   ```bash
   az sql server firewall-rule create \
     --resource-group rg-sql-labs \
     --server your-server \
     --name SchoolNetwork \
     --start-ip-address 192.168.1.0 \
     --end-ip-address 192.168.1.255
   ```

### Student Isolation

Current setup provides schema-level isolation:
- ✅ Students cannot see other students' schemas
- ✅ Students cannot modify server-level settings
- ✅ Students have CREATE TABLE rights only in their schema

To verify isolation:
```sql
-- Login as student1, try to access student2's schema
SELECT * FROM student2.Customers;  -- Should fail with permission error
```

### Password Security

- Use strong passwords (min 12 characters, mixed case, numbers, symbols)
- Consider implementing password rotation
- Use Azure AD authentication for enterprise scenarios

## 📈 Monitoring Student Progress

### Query Activity Monitoring

```sql
-- View recent queries by user (as admin)
SELECT 
    session_id,
    login_name,
    program_name,
    client_interface_name,
    login_time,
    last_request_start_time
FROM sys.dm_exec_sessions
WHERE is_user_process = 1
ORDER BY last_request_start_time DESC;
```

### Database Metrics

View in Azure Portal:
- DTU/CPU usage
- Connection count
- Query performance
- Storage usage

### GitHub Integration

Track student submissions:
- Commit frequency
- Completed exercises
- Code quality

## 🧪 Creating Additional Labs

### Adding a New Lab Notebook

1. Create new notebook file:
   ```bash
   touch notebooks/Lab-03-Joins.ipynb
   ```

2. Follow the structure:
   - Connection setup cell
   - Learning objectives
   - Examples with explanations
   - Exercises
   - Challenge problems
   - Summary

3. Test thoroughly as a student user

4. Update README with new lab description

### Adding New Sample Data

```sql
-- Add new table to existing schemas
DECLARE @schema_name VARCHAR(50) = 'student1';
DECLARE @sql NVARCHAR(MAX);

SET @sql = N'
CREATE TABLE ' + @schema_name + '.NewTable (
    ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100)
);';

EXEC sp_executesql @sql;
```

## 🐛 Troubleshooting

### Students Can't Connect

1. Check firewall rules:
   ```bash
   az sql server firewall-rule list \
     --resource-group rg-sql-labs \
     --server your-server
   ```

2. Verify credentials:
   ```sql
   -- Check if login exists
   SELECT name FROM sys.sql_logins WHERE name LIKE 'student%';
   ```

3. Test connection from your machine with student credentials

### Schema Permissions Issues

```sql
-- Verify schema ownership
SELECT s.name AS SchemaName, dp.name AS Owner
FROM sys.schemas s
INNER JOIN sys.database_principals dp ON s.principal_id = dp.principal_id
WHERE s.name LIKE 'student%';

-- Check user permissions
SELECT 
    USER_NAME(grantee_principal_id) AS UserName,
    OBJECT_SCHEMA_NAME(major_id) AS SchemaName,
    permission_name,
    state_desc
FROM sys.database_permissions
WHERE USER_NAME(grantee_principal_id) LIKE 'student%';
```

### Performance Issues

If database is slow:
1. Check DTU usage in Azure Portal
2. Consider upgrading to Standard tier
3. Review slow queries in Query Performance Insight

## 📞 Support Resources

- [Azure SQL Database documentation](https://docs.microsoft.com/azure/azure-sql/)
- [SQL Notebooks in Azure Data Studio](https://docs.microsoft.com/sql/azure-data-studio/notebooks-guidance)
- [GitHub Classroom documentation](https://classroom.github.com/help)

## 🔄 Maintenance Schedule

**Weekly:**
- Review student activity logs
- Check database performance metrics
- Monitor costs

**Monthly:**
- Backup student work (export repositories)
- Review and update lab content
- Optimize database if needed

**End of Course:**
- Export final student submissions
- Delete Azure resources
- Archive repository

---

**Questions?** Contact the lab administrator or open an issue in the repository.
