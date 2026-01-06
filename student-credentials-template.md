# Student Credentials Template
# Use this to distribute credentials securely to students

## Student 1
- **Name**: [Student Name]
- **Username**: `student1`
- **Password**: `[GenerateSecurePassword]`

## Student 2
- **Name**: [Student Name]
- **Username**: `student2`
- **Password**: `[GenerateSecurePassword]`

## Student 3
- **Name**: [Student Name]
- **Username**: `student3`
- **Password**: `[GenerateSecurePassword]`

## Student 4
- **Name**: [Student Name]
- **Username**: `student4`
- **Password**: `[GenerateSecurePassword]`

## Student 5
- **Name**: [Student Name]
- **Username**: `student5`
- **Password**: `[GenerateSecurePassword]`

---

## Connection Information (Same for All Students)

**Server**: `your-server.database.windows.net`  
**Database**: `students-lab-db`  
**Authentication**: SQL Server Authentication  
**Encryption**: Required (Encrypt=True)

## Connection String Format

```
Server=your-server.database.windows.net;Database=students-lab-db;User Id=[USERNAME];Password=[PASSWORD];Encrypt=True;TrustServerCertificate=False;
```

## Schema Assignment

Each student has their own schema with the same structure:
- student1 → Schema: `student1`
- student2 → Schema: `student2`
- student3 → Schema: `student3`
- student4 → Schema: `student4`
- student5 → Schema: `student5`

## Important Notes

- Students can only access their assigned schema
- All queries should use the format: `SELECT * FROM studentX.TableName`
- Students cannot see or modify other students' data
- Change passwords on first login (optional)

## Security Reminders

- ⚠️ Do not share this file publicly
- ⚠️ Send credentials via secure channels only
- ⚠️ Remind students not to share their passwords
- ⚠️ Delete this file after distributing credentials

---

**Repository URL**: [Your GitHub Repo URL]  
**Setup Guide**: See README.md in repository  
**Instructor Contact**: [Your Contact Information]
