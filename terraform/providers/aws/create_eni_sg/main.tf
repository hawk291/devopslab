provider "aws" {
  region = "eu-central-1"
}

resource "random_id" "suffix" {
    byte_length = 4
}

# crate a new VPC for this task 
resource "aws_vpc" "devops-task-3-vpc" {
  cidr_block = var.dev_cidr

  tags = {
    Name = "devops-task-3-vpc-${random_id.suffix.hex}"
  }
}

# create a new subnet 
resource "aws_subnet" "dev-subnet" {
  vpc_id = aws_vpc.devops-task-3-vpc.id
  cidr_block = var.dev_cidr

  tags = {
    Name = "dev-subnet-${random_id.suffix.hex}"
  }
}

module "create_eni_sg" {
  source              = "./modules/create_eni_sg"
  vpc_id              = aws_vpc.devops-task-3-vpc.id
  dev_cidr            = var.dev_cidr
  subnet_id           = aws_subnet.dev-subnet.id
  private_ips         = var.private_ips
  from_port           = var.from_port
  to_port             = var.to_port
  protocol            = var.protocol
  sg_name             = var.sg_name
  outbound_all        = var.outbound_all
  net_interface_count = var.net_interface_count
}

