resource "aws_eks_addon" "pod_identity_agent" {
  cluster_name                = var.cluster_name
  addon_name                  = "eks-pod-identity-agent"
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
  addon_version               = var.pod_identity_agent_version
  tags = merge(var.tags, {
    Name = "${var.name_prefix}-eks-pod-identity-agent"
  })
}

resource "aws_eks_addon" "metrics_server" {
  cluster_name                = var.cluster_name
  addon_name                  = "metrics-server"
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
  addon_version               = var.metrics_server_version
  tags = merge(var.tags, {
    Name = "${var.name_prefix}-metrics-server"
  })
}
