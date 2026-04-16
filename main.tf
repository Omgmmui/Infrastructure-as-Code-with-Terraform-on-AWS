module "networking" {
  source = "../modules/networking"

  environment          = var.environment
  owner                = var.owner
  cost_centre          = var.cost_centre
  project_name         = var.project_name
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "security" {
  source = "../modules/security"

  environment  = var.environment
  owner        = var.owner
  cost_centre  = var.cost_centre
  project_name = var.project_name
  vpc_id       = module.networking.vpc_id
}

module "compute" {
  source = "../modules/compute"

  environment        = var.environment
  owner              = var.owner
  cost_centre        = var.cost_centre
  project_name       = var.project_name
  instance_type      = var.instance_type
  min_size           = var.min_size
  max_size           = var.max_size
  desired_capacity   = var.desired_capacity
  vpc_id             = module.networking.vpc_id
  public_subnet_ids  = module.networking.public_subnet_ids
  private_subnet_ids = module.networking.private_subnet_ids
  security_group_ids = [module.security.compute_sg_id]
}

module "database" {
  source = "../modules/database"

  environment          = var.environment
  owner                = var.owner
  cost_centre          = var.cost_centre
  project_name         = var.project_name
  db_instance_class    = var.db_instance_class
  db_allocated_storage = var.db_allocated_storage
  db_multi_az          = var.db_multi_az
  vpc_id               = module.networking.vpc_id
  subnet_ids           = module.networking.private_subnet_ids
  security_group_ids   = [module.security.database_sg_id]
}
