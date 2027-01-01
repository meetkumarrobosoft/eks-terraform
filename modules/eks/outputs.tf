output "cluster_name" {
  value       = aws_eks_cluster.eks.name
  description = "EKS Cluster Name"
}

output "cluster_role_arn" {
  value       = aws_iam_role.cluster.arn
  description = "IAM role ARN used by the cluster"
}

output "cluster_endpoint" {
  value       = aws_eks_cluster.eks.endpoint
  description = "EKS Cluster Endpoint"
}

output "cluster_certificate_authority_data" {
  value       = aws_eks_cluster.eks.certificate_authority[0].data
  description = "EKS Cluster Certificate Authority Data"
  sensitive   = true
}

output "node_group_name" {
  value       = aws_eks_node_group.node_group.node_group_name
  description = "EKS Node Group Name"
}

output "node_role_arn" {
  value       = aws_iam_role.node.arn
  description = "IAM role ARN used by the worker nodes"
}

output "cloudwatch_log_group_name" {
  value       = aws_cloudwatch_log_group.eks.name
  description = "CloudWatch log group name for EKS control plane logs"
}