module "networking" {
  source             = "./modules/networking"
  vpc_cidr           = "10.0.0.0/16"
  public_subnet_cidr = "10.0.1.0/24"
  project_name       = var.project_name
}

module "security" {
  source       = "./modules/security"
  vpc_id       = module.networking.vpc_id
  project_name = var.project_name
  ssh_cidr     = var.ssh_cidr
}

module "ec2" {
  source            = "./modules/ec2"
  project_name      = var.project_name
  subnet_id         = module.networking.public_subnet_id
  security_group_id = module.security.security_group_id
  instance_type     = "t3.micro"

  depends_on = [
    module.networking,
    module.security
  ]
}