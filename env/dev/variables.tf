variable "aws_region" {
  description = "AWS region where the VPC and subnets will be created"
  type        = string
}

variable "environment_name" {
  description = "The environment name"
  type        = string
}

variable "cluster_name" {
  description = "Name of the EKS cluster, used for Kubernetes subnet discovery tags"
  type        = string
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "name_prefix" {
  description = "Prefix used in the Name tag of every resource"
  type        = string
}

variable "cluster_version" {
  description = "EKS Cluster Version"
  type        = string
}

variable "enabled_cluster_log_types" {
  description = "Control plane log types to send to CloudWatch"
  type        = list(string)
  default     = ["api", "audit", "authenticator", "controllerManager", "scheduler"]
}

variable "tags" {
  description = "Tags to apply to all resources created by this module"
  type        = map(string)
}

variable "node_group" {
  description = "Name of the EKS Node Group"
  type        = string
}

variable "desired_size" {
  description = "Desired number of nodes"
  type        = number
}

variable "min_size" {
  description = "Minimum number of nodes"
  type        = number
}

variable "max_size" {
  description = "Maximum number of nodes"
  type        = number
}

variable "instance_types" {
  description = "EC2 instance types for the node group"
  type        = list(string)
}

variable "log_retention_days" {
  description = "Days to keep EKS control plane logs in CloudWatch"
  type        = number
}

variable "public_access_cidrs" {
  description = "CIDR blocks allowed to reach the public EKS API endpoint"
  type        = list(string)
}