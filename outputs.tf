output "instance_id" {
  description = "ID of the created EC2 instance."
  value       = aws_instance.this.id
}

output "instance_public_ip" {
  description = "Public IPv4 address of the created EC2 instance."
  value       = aws_instance.this.public_ip
}

output "instance_ami_id" {
  description = "Amazon Linux 2023 AMI used by the instance."
  value       = data.aws_ami.amazon_linux.id
}
