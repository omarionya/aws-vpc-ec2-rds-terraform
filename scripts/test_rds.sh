#!/bin/bash
# Test RDS MySQL connectivity from EC2
# Assumes you are already SSH'ed into EC2 instance

RDS_ENDPOINT=$(terraform output -raw db_endpoint)
DB_USER="adminuser"
DB_PASS="Password123"

echo "Testing MySQL connection to RDS at $RDS_ENDPOINT..."
mysql -h $RDS_ENDPOINT -u $DB_USER -p$DB_PASS -e "SHOW DATABASES;"

