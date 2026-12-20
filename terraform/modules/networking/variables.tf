variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "zero-trust-bastion"
}

variable "environment" {
  description = "Environment where the infrastructure will be deployed"
  type        = string
  default     = "lab"
}