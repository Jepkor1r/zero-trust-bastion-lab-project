variable "instance_type" {
  description = "EC2 instance type for the lab instances"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Name of the AWS EC2 key pair"
  type        = string
}

variable "public_subnet_id" {
  description = "ID of the public subnet for the bastion host"
  type        = string
}

variable "private_subnet_id" {
  description = "ID of the private subnet for the private host"
  type        = string
}

variable "bastion_security_group_id" {
  description = "Security group ID attached to the bastion host"
  type        = string
}

variable "private_host_security_group_id" {
  description = "Security group ID attached to the private host"
  type        = string
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}