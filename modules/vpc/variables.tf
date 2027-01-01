variable "aws_region" {
  description = "AWS region where the VPC and subnets will be created"
  type        = string
}

variable "availability_zone_count" {
  description = "Number of Availability Zones to spread subnets across"
  type        = number
  default     = 2
}

variable "environment_name" {
  description = "Environment name used for resource naming and tagging, e.g. dev, staging, prod"
  type        = string
}

variable "tags" {
  description = "Tags to apply to all resources created by this module"
  type        = map(string)
}

variable "cidr_block" {
  description = "CIDR block for the VPC, e.g. 10.0.0.0/16"
  type        = string
}

variable "subnet_newbits" {
  description = "Number of new bits to add to the VPC CIDR to generate subnets (e.g. 8 means /24 from /16)"
  type        = number
  default     = 8
}

variable "cluster_name" {
  description = "Name of the EKS cluster, used for Kubernetes subnet discovery tags"
  type        = string
}

variable "name_prefix" {
  description = "Prefix used in the Name tag of every resource"
  type        = string
}
