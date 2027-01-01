output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = module.vpc.private_subnet_ids
}

output "public_subnet_map" {
  description = "Map of Availability Zone name to public subnet ID"
  value       = module.vpc.public_subnet_map
}

output "private_subnet_map" {
  description = "Map of Availability Zone name to private subnet ID"
  value       = module.vpc.private_subnet_map
}

output "cluster_name" {
  description = "EKS Cluster Name"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "EKS Cluster Endpoint"
  value       = module.eks.cluster_endpoint
}

output "cluster_certificate_authority_data" {
  description = "EKS Cluster Certificate Authority Data"
  value       = module.eks.cluster_certificate_authority_data
  sensitive   = true
}

output "cluster_role_arn" {
  value       = module.eks.cluster_role_arn
  description = "IAM role ARN used by the cluster"
}

output "node_group_name" {
  value       = module.eks.node_group_name
  description = "EKS Node Group Name"
}

output "node_role_arn" {
  value       = module.eks.node_role_arn
  description = "IAM role ARN used by the worker nodes"
}

output "cloudwatch_log_group_name" {
  value       = module.eks.cloudwatch_log_group_name
  description = "CloudWatch log group name for EKS control plane logs"
}