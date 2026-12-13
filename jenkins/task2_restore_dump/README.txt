Task 2: Restore last MySQL dump from aws s3

Create a Jenkins job that takes the last mysql dump from aws s3 and restores it in mysql database, which runs inside docker container.

Challenges:
- discovered aws s3api as a way to sort s3 objects
- was stuck on importing the dump to mysql, running inside docker, this command: sudo docker exec -i "${container}" mysql -u root -p"${MYSQL_ROOT_PASSWORD}" "${db_name}" < "${db_name}.sql". Figured out that "-i" flag is important for docker to attach stdin from host to container. The more interesting it reports successfully imported the db, however it's false positive.
- discovered AWS CLI JMESPath -  JSON query language powering client-side filtering in AWS CLI via the --query parameter.
