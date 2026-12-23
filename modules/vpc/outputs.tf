output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = [for s in aws_subnet.public_subnet : s.id]
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = [for s in aws_subnet.private_subnet : s.id]
}

output "public_subnet_map" {
  description = "Map of Availability Zone name to public subnet ID"
  value       = { for az, subnet in aws_subnet.public_subnet : az => subnet.id }
}

output "private_subnet_map" {
  description = "Map of Availability Zone name to private subnet ID"
  value       = { for az, subnet in aws_subnet.private_subnet : az => subnet.id }
}
