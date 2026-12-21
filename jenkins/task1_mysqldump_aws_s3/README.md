# Task 1: Create a Jenkins job to sync MySQL dump to AWS S3

Write a Bash script that creates a MySQL dump of a database while ignoring the "logs" table. The dump should be saved in a zip format with a timestamp. Finally, copy the dump to an AWS S3 bucket. Create a Jenkins job that executes this script at 12 AM every Saturday.

I had to spin up two new VMs for Jenkins Controller and Agent, which had Docker to run a MySQL instance. awscli was installed on the Jenkins agent to talk to AWS. The most challenging part was to understand how Jenkins jobs work, different connectivity issues and secrets.
