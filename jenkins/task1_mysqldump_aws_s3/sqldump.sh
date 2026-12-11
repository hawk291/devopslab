# This is a Jenkins freestyle project with a build step Execute shell. 
# This script runs on the Jenkins Agent.

#!/usr/bin/bash

# aws creds pulled from Jenkins credentials
export AWS_ACCESS_KEY_ID=${AWS_ACCESS_KEY_ID}
export AWS_SECRET_ACCESS_KEY=${AWS_SECRET_ACCESS_KEY}

db_name=monitoring
container=mysql
backup_name="${db_name}_dump.sql"
table2ignore="${db_name}.logs"
bucket="<aws_s3_bucket_name>"

# dump all tables from "monitoring" database, except the table "logs"
# MYSQL_ROOT_PASSWORD variable pulled also from Jenkins credentials.
docker exec "$container" mysqldump -u root -p"${MYSQL_ROOT_PASSWORD}" --ignore-table="$table2ignore" "$db_name" > "$backup_name"

# archive mysql dump
zip "$backup_name".zip "$backup_name"

# copy mysql archive to aws s3 bucket
aws s3 cp ./*.zip s3://"$bucket"
