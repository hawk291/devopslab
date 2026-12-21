provider "aws" {
  region = "eu-central-1"
}

# Create a new VPC
resource "aws_vpc" "devops-task4-vpc" {
  cidr_block = var.dev_cidr
}

module "create_eni_sg" {
  source      = "./modules/create_eni_sg"
  vpc_id      = aws_vpc.dev_vpc.id
  dev_cidr    = var.dev_cidr
  subnet_id   = var.subnet_id
  private_ips = var.private_ips
  from_port   = var.from_port
  to_port     = var.to_port
  protocol    = var.protocol
  sg_name     = var.sg_name
}

