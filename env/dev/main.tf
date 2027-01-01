module "vpc" {
  source           = "../../modules/vpc"
  aws_region       = var.aws_region
  name_prefix      = var.name_prefix
  environment_name = var.environment_name
  cluster_name     = var.cluster_name
  cidr_block       = var.vpc_cidr
  tags             = var.tags
}
