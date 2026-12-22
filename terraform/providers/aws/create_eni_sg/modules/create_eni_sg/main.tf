resource "random_id" "suffix" {
    byte_length = 4
}

# create a Security Group (SG)
resource "aws_security_group" "allow_https" {
  name        = "${var.sg_name}-${random_id.suffix.hex}"
  description = "Allow https inbound and outbound traffic"
  vpc_id      = var.vpc_id
}

resource "aws_vpc_security_group_ingress_rule" "allow_ingress_https" {
  security_group_id = aws_security_group.allow_https.id
  cidr_ipv4         = var.dev_cidr
  from_port         = var.from_port
  to_port           = var.to_port
  ip_protocol       = var.protocol
}

resource "aws_vpc_security_group_egress_rule" "allow_egress_https" {
  security_group_id = aws_security_group.allow_https.id
  cidr_ipv4         = var.outbound_all
  from_port         = var.from_port
  to_port           = var.to_port
  ip_protocol       = var.protocol
}

# create an Elastic Network Interface (ENI)
resource "aws_network_interface" "dev-eni" {
  count           = var.net_interface_count
  subnet_id       = var.subnet_id
  private_ips     = var.private_ips
  security_groups = [aws_security_group.allow_https.id]

  tags = {
    Name = "dev-eni-${count.index}-${random_id.suffix.hex}"
  }
}

