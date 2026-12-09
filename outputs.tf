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

output "instance_private_key" {
  description = "Private SSH key for the Terraform-managed EC2 key pair. Keep it secret."
  value       = tls_private_key.instance.private_key_pem
  sensitive   = true
}
