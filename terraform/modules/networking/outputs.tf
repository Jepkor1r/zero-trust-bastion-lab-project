output "vpc_id" {
  description = "ID of the VPC created by this networking module"
  value       = aws_vpc.main.id
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC created by this networking module"
  value       = aws_vpc.main.cidr_block
}