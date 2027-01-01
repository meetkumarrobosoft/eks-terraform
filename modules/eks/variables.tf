variable "cluster_name" {
  description = "Name of the EKS cluster, used for Kubernetes subnet discovery tags"
  type        = string
}

variable "cluster_version" {
  description = "EKS Cluster Version"
  type        = string
}

variable "private_subnet_ids" {
  description = "IDs of the private subnets where worker nodes and the cluster ENIs are placed"
  type        = list(string)
}

variable "public_access_cidrs" {
  description = "CIDR blocks allowed to reach the public EKS API endpoint (for example your IP as x.x.x.x/32). Use a narrow range, not 0.0.0.0/0"
  type        = list(string)
}

variable "enabled_cluster_log_types" {
  description = "Control plane log types to send to CloudWatch"
  type        = list(string)
  default     = ["api", "audit", "authenticator", "controllerManager", "scheduler"]
}

variable "node_group" {
  description = "Name of the EKS Node Group"
  type        = string
}

variable "instance_types" {
  description = "EC2 instance types for the node group"
  type        = list(string)
}

variable "desired_size" {
  description = "Desired Size of nodes"
  type        = number

  validation {
    condition     = var.min_size <= var.desired_size && var.desired_size <= var.max_size
    error_message = "Require min_size <= desired_size <= max_size."
  }
}

variable "min_size" {
  description = "Min Size of nodes"
  type        = number
}

variable "max_size" {
  description = "Max Size of nodes"
  type        = number
}

variable "name_prefix" {
  description = "Prefix used in the Name tag of every resource"
  type        = string
}

variable "tags" {
  description = "Tags to apply to all resources created by this module"
  type        = map(string)
}

variable "log_retention_days" {
  description = "Retention in days for the EKS control plane CloudWatch log group (for example 14)"
  type        = number
}