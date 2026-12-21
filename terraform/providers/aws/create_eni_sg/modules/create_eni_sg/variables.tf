# MODULE'S VARIABLES
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group
# Security Group (SG) variables
#  allowed_cidr      = aws_vpc.main.cidr_block
#  from_port         = 443
#  to_port           = 443
#  ip_protocol       = "tcp"

variable "dev_cidr" {
  description = "The CIDR block allowed to access the ENI"
  type        = string
}

variable "from_port" {
  description = "First port in the range to allow"
  type        = number
}

variable "to_port" {
  description = "Last port in the range to allow"
  type        = number
}

variable "protocol" {
  description = "Protocol of the allowed port"
  type        = string
}

variable "outbound_all" {
  description = "Allow all outbound https traffic"
  type        = string
}

# https://registry.terraform.io/providers/hashicorp/aws/3.9.0/docs/resources/network_interface 
# Elastic Network Interface (ENI) variables
# subnet_id       = aws_subnet.public_a.id
# private_ips     = ["10.0.0.50"]
# security_groups = [aws_security_group.web.id]

variable "subnet_id" {
  description = "Private Subnet ID used for SG and ENI"
  type        = string
}

variable "private_ips" {
  description = "Private IPs used for SG and ENI"
  type        = list(string)
}

variable "sg_name" {
  description = "SG name"
  type        = string
}






