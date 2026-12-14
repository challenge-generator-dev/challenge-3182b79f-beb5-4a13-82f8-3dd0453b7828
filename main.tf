# La composición raíz conecta la red privada con el cómputo y ejecuta la
# validación únicamente después de que la instancia ha sido creada.
module "network" {
  source = "./modules/network"

  service_name        = var.service_name
  environment         = var.environment
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  availability_zone   = var.availability_zone
  allowed_ssh_cidr    = var.allowed_ssh_cidr
  application_port    = var.application_port
  tags                = var.tags
}

module "compute" {
  source = "./modules/compute"

  service_name            = var.service_name
  environment             = var.environment
  instance_type           = var.instance_type
  subnet_id               = module.network.private_subnet_id
  security_group_ids      = [module.network.security_group_id]
  enable_public_ip        = var.enable_public_ip
  expected_instance_state = var.expected_instance_state
  tags                    = var.tags
}

module "validation" {
  source = "./modules/validation"

  instance_id    = module.compute.instance_id
  expected_state = var.expected_instance_state
}