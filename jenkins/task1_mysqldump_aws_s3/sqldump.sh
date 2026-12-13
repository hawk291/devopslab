# THIS IS A JENKINS JOB
#!/usr/bin/bash
export AWS_ACCESS_KEY_ID=${AWS_ACCESS_KEY_ID}
export AWS_SECRET_ACCESS_KEY=${AWS_SECRET_ACCESS_KEY}

db_name=monitoring
container=mysql
backup_name="${db_name}.sql"
table2ignore="${db_name}.logs"
bucket=""

# dump all tables from "monitoring" database, except the table "logs"
docker exec "${container}" mysqldump -u root -p"${MYSQL_ROOT_PASSWORD}" --ignore-table="${table2ignore}" "${db_name}" > "${backup_name}"

# archive mysql dump
zip "${backup_name}".$(date +%Y%m%d_%H%M).zip "${backup_name}"

last_dump=$(ls -t *.zip 2>/dev/null | head -n 1)

if [ -z "$last_dump" ]; then
    echo "Error: zipped dump not found in the current directory."
    exit 1
fi

if aws s3 cp "$last_dump" "s3://${bucket}/"; then
	docker exec "${container}" mysql -u root -p"${MYSQL_ROOT_PASSWORD}" -e "DROP DATABASE ${db_name}; CREATE DATABASE ${db_name};"
    echo "Database wiped and recreated successfully."
else
	echo "Failed to sync dump to s3, no db drop"
fi
