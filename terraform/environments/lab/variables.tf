variable "aws_region" {
  description = "AWS region where the Zero Trust Bastion Lab will be deployed"
  type        = string
  default     = "eu-north-1"
}

variable "trusted_ip" {
  description = "Your trusted public IPv4 address in CIDR notation"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.trusted_ip)) && can(regex("/32$", var.trusted_ip))
    error_message = "The trusted IP must be a valid IPv4 CIDR with a /32 prefix."
  }
}
