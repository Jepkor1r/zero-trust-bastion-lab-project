locals {
  bastion_sg_name      = "${var.project_name}-${var.environment}-bastion-sg"
  private_host_sg_name = "${var.project_name}-${var.environment}-private-host-sg"
}

resource "aws_security_group" "bastion" {
  name        = local.bastion_sg_name
  description = "Controls inbound and outbound traffic for the bastion host"
  vpc_id      = var.vpc_id

  tags = {
    Name        = local.bastion_sg_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_security_group" "private_host" {
  name        = local.private_host_sg_name
  description = "Controls inbound and outbound traffic for the private host"
  vpc_id      = var.vpc_id

  tags = {
    Name        = local.private_host_sg_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_vpc_security_group_ingress_rule" "bastion_ssh" {
  description       = "Allow SSH from trusted public IP"
  security_group_id = aws_security_group.bastion.id
  ip_protocol       = "tcp"
  from_port         = 22
  to_port           = 22
  cidr_ipv4         = var.trusted_ip
}

resource "aws_vpc_security_group_ingress_rule" "private_host_ssh" {
  description                  = "Allow SSH only from bastion security group"
  security_group_id            = aws_security_group.private_host.id
  referenced_security_group_id = aws_security_group.bastion.id
  ip_protocol                  = "tcp"
  from_port                    = 22
  to_port                      = 22
}

resource "aws_vpc_security_group_egress_rule" "bastion_to_private_host" {
  description                  = "Allow SSH from bastion to private host"
  security_group_id            = aws_security_group.bastion.id
  referenced_security_group_id = aws_security_group.private_host.id
  ip_protocol                  = "tcp"
  from_port                    = 22
  to_port                      = 22
}

resource "aws_vpc_security_group_egress_rule" "bastion_https" {
  description       = "Allow HTTPS outbound traffic"
  security_group_id = aws_security_group.bastion.id
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
  cidr_ipv4         = "0.0.0.0/0"
}
