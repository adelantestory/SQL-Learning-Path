
-- ===================================================================
-- SECTION 2: Run on STUDENTS-LAB-DB database
-- Connect to: students-lab-db database BEFORE running this section
-- Must run as Azure SQL Server admin
-- ===================================================================

-- Drop users if they exist (with error handling)
DROP USER IF EXISTS student1;
DROP USER IF EXISTS student2;
DROP USER IF EXISTS student3;
DROP USER IF EXISTS student4;
DROP USER IF EXISTS student5;
GO

-- Create users fresh
CREATE USER student1 FOR LOGIN student1;
CREATE USER student2 FOR LOGIN student2;
CREATE USER student3 FOR LOGIN student3;
CREATE USER student4 FOR LOGIN student4;
CREATE USER student5 FOR LOGIN student5;
GO

PRINT 'Database users created';
GO

-- Transfer schema ownership to respective students
ALTER AUTHORIZATION ON SCHEMA::student1 TO student1;
ALTER AUTHORIZATION ON SCHEMA::student2 TO student2;
ALTER AUTHORIZATION ON SCHEMA::student3 TO student3;
ALTER AUTHORIZATION ON SCHEMA::student4 TO student4;
ALTER AUTHORIZATION ON SCHEMA::student5 TO student5;
GO

PRINT 'Schema ownership transferred to student users';
PRINT 'Each student now has full control over their own schema';
GO

PRINT 'Database users created and permissions granted';
PRINT '';
PRINT 'Student Credentials (share these securely):';
PRINT 'student1 / SecurePass1!';
PRINT 'student2 / SecurePass2!';
PRINT 'student3 / SecurePass3!';
PRINT 'student4 / SecurePass4!';
PRINT 'student5 / SecurePass5!';
PRINT '';
PRINT 'IMPORTANT: Change these passwords to secure ones before sharing!';
GO
