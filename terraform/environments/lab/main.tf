locals {
  project_name = "zero-trust-bastion"
  environment  = "lab"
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