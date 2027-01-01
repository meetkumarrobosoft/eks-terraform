variable "cluster_name" {
  description = "Name of the EKS cluster to install controllers into"
  type        = string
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

variable "vpc_id" {
  description = "VPC Id"
  type        = string
}

variable "aws_region" {
  description = "AWS Region"
  type        = string
}
