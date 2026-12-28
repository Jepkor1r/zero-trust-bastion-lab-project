output "bastion_instance_id" {
  description = "ID of the bastion EC2 instance"
  value       = aws_instance.bastion.id
}

output "bastion_public_ip" {
  description = "Public IPv4 address of the bastion instance"
  value       = aws_instance.bastion.public_ip
}

output "private_host_instance_id" {
  description = "ID of the private EC2 instance"
  value       = aws_instance.private_host.id
}

output "private_host_private_ip" {
  description = "Private IPv4 address of the private host"
  value       = aws_instance.private_host.private_ip
}