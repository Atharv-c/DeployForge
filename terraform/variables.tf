variable "aws_region" {
  description = "AWS region where infrastructure will be deployed"
  type        = string
  default     = "ap-south-1"
}

variable "ssh_allowed_cidr" {
  description = "Public IP address allowed to connect through SSH"
  type        = string
}

variable "ssh_public_key" {
  description = "Public SSH key used to access the EC2 instance"
  type        = string
}