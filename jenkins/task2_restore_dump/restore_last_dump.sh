# THIS IS A JENKINS JOB
#!/bin/bash

# aws creds pulled from Jenkins credentials
export AWS_ACCESS_KEY_ID=${AWS_ACCESS_KEY_ID}
export AWS_SECRET_ACCESS_KEY=${AWS_SECRET_ACCESS_KEY}

db_name=monitoring
container=mysql
bucket=""

rm -f ./*.zip
rm -f ./*.sql

last_dump=$(aws s3api list-objects-v2 --bucket "$bucket" \
    --query 'sort_by(Contents, &LastModified)[-1].Key' \
    --output text)

if [ -n "$last_dump" ]; then
    aws s3 cp "s3://${bucket}/${last_dump}" ./
else
    echo "Error: no files found in bucket."
    exit 1
fi

unzip "${last_dump}"

if sudo docker exec -i "${container}" mysql -u root -p"${MYSQL_ROOT_PASSWORD}" "${db_name}" < "${db_name}.sql"; then
	echo "Database restore successful!"
else
	echo "Database restore failed!"
    exit 1
fi


