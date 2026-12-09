variable "aws_region" {
  description = "AWS region in which to create the EC2 instance."
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "availability_zone" {
  description = "Availability Zone containing the subnet for the EC2 instance."
  type        = string
  default     = "us-east-1a"
}

variable "instance_name" {
  description = "Name tag for the EC2 instance."
  type        = string
  default     = "terraform-ec2"
}

variable "key_name" {
  description = "Name of the EC2 key pair generated and managed by Terraform."
  type        = string
}

variable "ssh_allowed_cidr" {
  description = "Optional IPv4 CIDR allowed to SSH to the instance. Leave null to disable inbound SSH."
  type        = string
  default     = null
  nullable    = true
}
