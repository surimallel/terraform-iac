# Terraform EC2 example

Creates an Amazon Linux 2023 EC2 instance in the AWS account's default VPC and
first available subnet. The instance uses encrypted root storage and requires
IMDSv2. Inbound SSH is disabled unless you explicitly configure it.

## Files

- `terraform.tf`: Terraform and AWS provider version constraints.
- `provider.tf`: AWS provider configuration.
- `main.tf`: Default VPC/subnet lookup, security group, AMI lookup, and instance.
- `variables.tf` and `terraform.tfvars`: Configurable deployment values.
- `outputs.tf`: Instance ID, public IP, and AMI ID.
- `Jenkinsfile`: Format, validation, plan, and manually approved apply stages.

## Deploy locally

Install Terraform and configure AWS credentials using an AWS profile, environment
variables, or an attached IAM role. Do not put AWS credentials in Terraform
files or `terraform.tfvars`.

Review `terraform.tfvars`, then run:

```sh
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan
terraform apply
```

To enable SSH, create an EC2 key pair and set `key_name` to its name and
`ssh_allowed_cidr` to your public IPv4 address in CIDR notation (for example,
`203.0.113.10/32`, replaced with your actual address). Do not use
`0.0.0.0/0`. If these values are left null, inbound SSH remains disabled.

Run `terraform destroy` when you no longer need the instance.

## Jenkins

Use a Jenkins agent with Terraform installed and the AWS Credentials Plugin
enabled. In Jenkins, add an AWS credential for the IAM user and set its
credential ID to `aws-terraform-creds`. The pipeline binds that credential
only while running Terraform commands; the IAM user's ARN does not need to be
in the Jenkinsfile. The pipeline validates and plans, then waits for manual
approval before applying the saved plan. Configure a remote Terraform backend
for reliable state persistence across builds. It does not store AWS credentials
in the repository.
