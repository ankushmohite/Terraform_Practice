# --------------------------------
# Default VPC
# --------------------------------

resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}


# --------------------------------
# Security Group
# --------------------------------

resource "aws_security_group" "allow_tls" {
  name        = "allow_tls"
  description = "Allow SSH and HTTP traffic"
  vpc_id      = aws_default_vpc.default.id
}


# --------------------------------
# SSH Inbound Rule - Port 22
# --------------------------------

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = var.ssh_cidr
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}


# --------------------------------
# HTTP Inbound Rule - Port 80
# --------------------------------

resource "aws_vpc_security_group_ingress_rule" "allow_http_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}


# --------------------------------
# Outbound Rule - Allow All Traffic
# --------------------------------

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}


# --------------------------------
# EC2 Instance
# --------------------------------

resource "aws_instance" "my_ec2" {
  ami                         = var.ami_id
  instance_type               = var.instance_type

  # AWS-generated Key Pair
  key_name = var.key_name

  # Attach Security Group
  vpc_security_group_ids = [
    aws_security_group.allow_tls.id
  ]

  associate_public_ip_address = true

  tags = {
    Name = "ec2-terra"
  }
}
