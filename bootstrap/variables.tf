variable "aws_region" {
  description = "AWS region where the Terraform state backend resources will be created"
  type        = string
  default     = "ap-south-1"
}

variable "prefix" {
  description = "Lowercase prefix used to build the globally unique S3 bucket name, e.g. your name or company"
  type        = string
  default     = "meetkumar"
}

variable "s3_bucket" {
  description = "Base name for the Terraform state S3 bucket, e.g. eks-tfstate"
  type        = string
  default     = "eks-tfstate"
}

variable "environment_name" {
  description = "Environment name used for tagging, e.g. dev, staging, prod"
  type        = string
  default     = "dev"
}
