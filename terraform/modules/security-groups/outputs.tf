output "bastion_security_group_id" {
  description = "ID of the bastion host security group"
  value       = aws_security_group.bastion.id
}

output "private_host_security_group_id" {
  description = "ID of the private host security group"
  value       = aws_security_group.private_host.id
}
