variable "cluster_name" {
  description = "Name of the EKS cluster to install add-ons into"
  type        = string
}

variable "pod_identity_agent_version" {
  description = "Version of the eks-pod-identity-agent add-on. Null uses the default for the cluster version."
  type        = string
  default     = null
}

variable "metrics_server_version" {
  description = "Version of the metrics-server add-on. Null uses the default for the cluster version."
  type        = string
  default     = null
}

variable "name_prefix" {
  description = "Prefix used for Name tags on add-ons"
  type        = string
}

variable "tags" {
  description = "Tags to apply to the EKS add-ons"
  type        = map(string)
  default     = {}
}