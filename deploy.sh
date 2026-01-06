#!/bin/bash

# Azure SQL Lab Deployment Script
# This script deploys the SQL Server and Database for student labs

set -e

# Configuration
RESOURCE_GROUP="rg-sql-labs"
LOCATION="westus3"
ADMIN_LOGIN="sqladmin"
ENVIRONMENT="dev"

echo "=== Azure SQL Lab Deployment ==="
echo ""

# Check if Azure CLI is installed
if ! command -v az &> /dev/null; then
    echo "Error: Azure CLI is not installed. Please install it first."
    exit 1
fi

# Check if logged in
echo "Checking Azure login status..."
az account show > /dev/null 2>&1 || {
    echo "Please login to Azure:"
    az login
}

# Display current subscription
echo ""
echo "Current subscription:"
az account show --query "{Name:name, SubscriptionId:id}" -o table
echo ""
read -p "Is this the correct subscription? (y/n): " confirm
if [[ $confirm != "y" ]]; then
    echo "Please run 'az account set --subscription <subscription-id>' to change subscriptions"
    exit 1
fi

# Get admin password
echo ""
read -sp "Enter SQL Admin Password (min 8 chars, must include uppercase, lowercase, number): " ADMIN_PASSWORD
echo ""

# Create resource group
echo ""
echo "Creating resource group: $RESOURCE_GROUP"
az group create \
    --name $RESOURCE_GROUP \
    --location $LOCATION

# Deploy Bicep template
echo ""
echo "Deploying Azure SQL Database..."
DEPLOYMENT_OUTPUT=$(az deployment group create \
    --resource-group $RESOURCE_GROUP \
    --template-file bicep/sql-lab.bicep \
    --parameters \
        administratorLogin=$ADMIN_LOGIN \
        administratorPassword=$ADMIN_PASSWORD \
        environmentName=$ENVIRONMENT \
    --query properties.outputs -o json)

# Extract outputs
SQL_SERVER=$(echo $DEPLOYMENT_OUTPUT | jq -r '.sqlServerFqdn.value')
DATABASE_NAME=$(echo $DEPLOYMENT_OUTPUT | jq -r '.databaseName.value')

echo ""
echo "=== Deployment Complete ==="
echo ""
echo "SQL Server: $SQL_SERVER"
echo "Database: $DATABASE_NAME"
echo "Admin Login: $ADMIN_LOGIN"
echo ""
echo "Next steps:"
echo "1. Run ./scripts/setup-student-schemas.sh to create student schemas"
echo "2. Update notebooks with connection string"
echo "3. Create student logins with ./scripts/create-student-logins.sh"
echo ""

# Save connection info
cat > connection-info.txt << EOF
SQL Server: $SQL_SERVER
Database: $DATABASE_NAME
Admin Login: $ADMIN_LOGIN

Student Connection String Template:
Server=$SQL_SERVER;Database=$DATABASE_NAME;User Id=<student_username>;Password=<student_password>;Encrypt=True;TrustServerCertificate=False;
EOF

echo "Connection information saved to: connection-info.txt"
