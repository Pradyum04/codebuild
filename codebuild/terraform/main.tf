module "vpc" {
  source   = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
  azs      = var.azs
}

module "ecr" {
  source    = "./modules/ecr"
  repo_name = var.repo_name
}

module "iam" {
  source = "./modules/iam"
}

module "ecs" {
  source             = "./modules/ecs"
  cluster_name       = var.cluster_name
  ecr_url            = module.ecr.repo_url
  subnets            = module.vpc.public_subnets
  security_group     = module.vpc.sg_id
  execution_role_arn = module.iam.execution_role_arn
}
