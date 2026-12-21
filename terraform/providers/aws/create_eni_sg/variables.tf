# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group
# Security Group (SG) variables, provided by User
#  allowed_cidr      = aws_vpc.main.cidr_block
#  from_port         = 443
#  to_port           = 443
#  ip_protocol       = "tcp"

variable "sg_name" {
  description = "Security Group name"
  type        = string
  default     = "devops-task4-sg-01"
}

variable "dev_cidr" {
  description = "The CIDR block allowed to access the ENI"
  type        = string
  default     = "172.31.48.0/24"
}

variable "from_port" {
  description = "First port in the range to allow"
  type        = number
  default     = 443
}

variable "to_port" {
  description = "Last port in the range to allow"
  type        = number
  default     = 443
}

variable "protocol" {
  description = "Protocol of the allowed port"
  type        = string
  default     = "tcp"
}

# https://registry.terraform.io/providers/hashicorp/aws/3.9.0/docs/resources/network_interface 
# Elastic Network Interface (ENI) variables, provided by User
# subnet_id       = aws_subnet.public_a.id
# private_ips     = ["10.0.0.50"]
# security_groups = [aws_security_group.web.id]

variable "subnet_id" {
  description = "Private Subnet ID"
  type        = string
  default     = ""
}

variable "private_ips" {
  description = "Private IPs"
  type        = list(string)
  default     = ["172.31.48.1"]
}






