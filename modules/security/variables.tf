variable "vpc_id" {
  description = "ID of the VPC where the security group will be created"
  type        = string
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}
variable "ssh_cidr" {
  description = "IP address range allowed to access SSH"
  type        = string
}