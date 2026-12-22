# Terraform module for AWS SG + ENI
This module creates an AWS Security Group (SG) and attaches it to an Elastic Network Interface (ENI).
The AWS Security Group allows inbound and outbound https traffic. 
User must provide variables in variables.tf of the root module.
The idea is that a user provides all requirements in the root module's main.tf. 
The module doesn't use outputs.tf

Challenges:
- The challenge was to understand that real values/user's input are defined in the root module's variables.tf; then the "wiring" happens in the root module's main.tf (pass variables to the child module).
- Realization that the root module's variables.tf doesn't have to expose all variables, as a user might use only a subset of variables. However module's variables.tf should contain all variables required for the module to complete its task.
- Awareness about uniqueness of AWS resources' names and creation order (first SG, second ENI)
- Clearer comprehension of variables vs. resource references  
