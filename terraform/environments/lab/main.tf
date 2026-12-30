locals {
  project_name = "zero-trust-bastion"
  environment  = "lab"
}

resource "aws_key_pair" "lab" {
  key_name   = "${local.project_name}-${local.environment}-key"
  public_key = file(pathexpand("~/.ssh/id_ed25519.pub"))

  tags = {
    Name        = "${local.project_name}-${local.environment}-key"
    Environment = local.environment
    ManagedBy   = "Terraform"
  }
}

module "networking" {
  source = "../../modules/networking"

  vpc_cidr            = "10.0.0.0/16"
  public_subnet_cidr  = cidrsubnet("10.0.0.0/16", 8, 1)
  private_subnet_cidr = cidrsubnet("10.0.0.0/16", 8, 2)

  project_name = local.project_name
  environment  = local.environment
}

module "security_groups" {
  source = "../../modules/security-groups"

  vpc_id       = module.networking.vpc_id
  trusted_ip   = var.trusted_ip
  project_name = local.project_name
  environment  = local.environment
}

module "compute" {
  source = "../../modules/compute"

  key_name = aws_key_pair.lab.key_name

  public_subnet_id  = module.networking.public_subnet_id
  private_subnet_id = module.networking.private_subnet_id

  bastion_security_group_id      = module.security_groups.bastion_security_group_id
  private_host_security_group_id = module.security_groups.private_host_security_group_id

  project_name = local.project_name
  environment  = local.environment
}
