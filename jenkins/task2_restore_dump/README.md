# Task 2: Create a Jenkins job that restores the latest MySQL dump from AWS S3 to the MySQL server.

This task logically continues task1 (save MySQL dump to S3). Here we create a Jenkins job that restores the MySQL dump from AWS S3 into a MySQL database running inside Docker. In my setup, Docker runs on the Jenkins agent.

Challenges:
- discovered aws s3api as a way to sort s3 objects
- was stuck on importing the dump to MySQL, running inside Docker, this command: sudo docker exec -i "${container}" mysql -u root -p"${MYSQL_RO
OT_PASSWORD}" "${db_name}" < "${db_name}.sql". Figured out that the "-i" flag is important for Docker to attach stdin from the host to the container. More interestingly, it reports successfully importing the db; however, it's a false positive.
- discovered AWS CLI JMESPath -  JSON query language powering client-side filtering in AWS CLI via the --query parameter.
