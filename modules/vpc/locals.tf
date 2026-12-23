data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  azs             = slice(data.aws_availability_zones.available.names, 0, var.availability_zone_count)
  public_subnets  = [for k, az in local.azs : cidrsubnet(var.cidr_block, var.subnet_newbits, k)]
  private_subnets = [for k, az in local.azs : cidrsubnet(var.cidr_block, var.subnet_newbits, k + 10)]

  public_subnet_map  = { for k, az in local.azs : az => local.public_subnets[k] }
  private_subnet_map = { for k, az in local.azs : az => local.private_subnets[k] }
}
