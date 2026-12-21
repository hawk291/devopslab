# Terraform module for AWS SG + ENI
This module creates an AWS Security Group (SG) and attaches it to an Elastic Network Interface (ENI).
The AWS Security Group allows inbound and outbound https traffic. 
User must provide variables in variables.tf of the root module.