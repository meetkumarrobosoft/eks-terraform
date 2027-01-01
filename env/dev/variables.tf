variable "aws_region" {
  description = "AWS region where the VPC and subnets will be created"
  type        = string
}

variable "environment_name" {
  description = "The environment name"
  type        = string
}

variable "cluster_name" {
  description = "The EKS Cluster name"
  type        = string
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "tags" {
  description = "Tags applied to all resources"
  type        = map(string)
}

variable "name_prefix" {
  description = "Prefix used in the Name tag of every resource"
  type        = string
}
