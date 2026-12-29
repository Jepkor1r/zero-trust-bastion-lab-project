variable "vpc_id" {
  description = "ID of the VPC where the security groups will be created"
  type        = string
}

variable "trusted_ip" {
  description = "Trusted public IPv4 address allowed to SSH into the bastion host"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.trusted_ip)) && can(regex("/32$", var.trusted_ip))
    error_message = "The trusted IP must be a valid IPv4 CIDR with a /32 prefix."
  }
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}
