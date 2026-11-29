variable "aws_region" {
  description = "AWS region where resources will be deployed"
  type        = string
  default     = "eu-west-2"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "terraform-wordpress"
}
variable "ssh_cidr" {
  description = "Authorised public IP address for SSH access"
  type        = string
}