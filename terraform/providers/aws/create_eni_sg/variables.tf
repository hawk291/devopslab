variable "outbound_all" {
  type = string
  description = "allow outbound traffic"
  default = "0.0.0.0/0"
}

# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group
# Security Group (SG) variables, provided by User

variable "sg_name" {
  description = "Security Group name"
  type        = string
  default     = "devops-task-3-sg"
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

variable "net_interface_count" {
  description = "Number of network interfaces"
  type = number
  default = 1
}

variable "private_ips" {
  description = "Private IPs"
  type        = list(string)
  default     = ["172.31.48.10"]
}






