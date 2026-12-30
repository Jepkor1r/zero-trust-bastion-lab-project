output "vpc_id" {
  description = "ID of the VPC created by the networking module"
  value       = module.networking.vpc_id
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC created by the networking module"
  value       = module.networking.vpc_cidr_block
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = module.networking.public_subnet_id
}

output "private_subnet_id" {
  description = "ID of the private subnet"
  value       = module.networking.private_subnet_id
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = module.networking.internet_gateway_id
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = module.networking.public_route_table_id
}

output "bastion_security_group_id" {
  description = "ID of the bastion security group"
  value       = module.security_groups.bastion_security_group_id
}

output "private_host_security_group_id" {
  description = "ID of the private host security group"
  value       = module.security_groups.private_host_security_group_id
}

output "bastion_instance_id" {
  description = "ID of the bastion EC2 instance"
  value       = module.compute.bastion_instance_id
}

output "bastion_public_ip" {
  description = "Public IPv4 address of the bastion instance"
  value       = module.compute.bastion_public_ip
}

output "private_host_instance_id" {
  description = "ID of the private EC2 instance"
  value       = module.compute.private_host_instance_id
}

output "private_host_private_ip" {
  description = "Private IPv4 address of the private host"
  value       = module.compute.private_host_private_ip
}
