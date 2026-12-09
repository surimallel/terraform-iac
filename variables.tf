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

variable "instance_name" {
  description = "Name tag for the EC2 instance."
  type        = string
  default     = "terraform-ec2"
}

variable "key_name" {
  description = "Optional name of an existing EC2 key pair for SSH access."
  type        = string
  default     = null
  nullable    = true
}

variable "ssh_allowed_cidr" {
  description = "Optional IPv4 CIDR allowed to SSH to the instance. Leave null to disable inbound SSH."
  type        = string
  default     = null
  nullable    = true
}
