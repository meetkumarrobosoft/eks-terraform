module "vpc" {
  source           = "../../modules/vpc"
  aws_region       = var.aws_region
  name_prefix      = var.name_prefix
  environment_name = var.environment_name
  cluster_name     = var.cluster_name
  cidr_block       = var.vpc_cidr
  tags             = var.tags
}


module "eks" {
  source             = "../../modules/eks"
  cluster_name       = var.cluster_name
  cluster_version    = var.cluster_version
  private_subnet_ids = module.vpc.private_subnet_ids
  name_prefix        = var.name_prefix
  tags               = var.tags
  node_group         = var.node_group
  desired_size       = var.desired_size
  min_size           = var.min_size
  max_size           = var.max_size
  instance_types     = var.instance_types
  log_retention_days = var.log_retention_days
}

module "eks_addons" {
  source       = "../../modules/eks-addons"
  cluster_name = module.eks.cluster_name
  name_prefix  = var.name_prefix
  tags         = var.tags
  depends_on   = [module.eks]
}
