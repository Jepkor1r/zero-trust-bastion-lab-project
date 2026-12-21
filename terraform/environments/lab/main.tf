module "networking" {
  source              = "../../modules/networking"
  vpc_cidr            = "10.0.0.0/16"
  public_subnet_cidr  = cidrsubnet("10.0.0.0/16", 8, 1)
  private_subnet_cidr = cidrsubnet("10.0.0.0/16", 8, 2)
  project_name        = "zero-trust-bastion"
  environment         = "lab"
}