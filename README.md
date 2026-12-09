# Terraform EC2 example

Creates an Amazon Linux 2023 EC2 instance in the AWS account's default VPC and
configured Availability Zone. The instance uses encrypted root storage and
requires IMDSv2. Inbound SSH is disabled unless you explicitly configure it.

## Files

- `terraform.tf`: Terraform, AWS provider, and TLS provider version constraints.
- `provider.tf`: AWS provider configuration.
- `main.tf`: Default VPC/subnet lookup, security group, AMI lookup, and instance.
- `variables.tf` and `terraform.tfvars`: Configurable deployment values.
- `outputs.tf`: Instance details and the sensitive SSH private-key output.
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

Terraform creates an RSA key pair named by `key_name` in `terraform.tfvars`
and attaches it to the EC2 instance. To enable SSH, set `ssh_allowed_cidr` to
your public IPv4 address in CIDR notation (for example, `203.0.113.10/32`,
replaced with your actual address). Do not use `0.0.0.0/0`; leaving this value
null keeps inbound SSH disabled.

The subnet is selected from `availability_zone` in `terraform.tfvars`. The
default is `us-east-1a`, where `t3.micro` is supported in `us-east-1`. If you
change the AWS region or instance type, choose an Availability Zone that has
both a default-VPC subnet and support for that instance type.

Terraform stores the generated private key in state and in saved plan files.
Protect both: use an encrypted remote backend with restricted access, secure
the Jenkins workspace, and never commit state or plan files. Retrieve the key
only when needed with `terraform output -raw instance_private_key` and save it
to a secure location; do not print it in build logs. If the private key is lost,
Terraform cannot recover it after the state is lost, and replacing the key pair
does not update an already-running instance's authorized keys.

Run `terraform destroy` when you no longer need the instance.

## Jenkins

Use a Jenkins agent with Terraform and the Credentials Binding Plugin enabled.
In Jenkins, add a `Username with password` credential for the IAM user:
use the AWS access key ID as the username, the AWS secret access key as the
password, and set the credential ID to `aws-terraform-creds`. The pipeline
binds these values as `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` only
while running Terraform commands. The IAM user's ARN does not need to be in
the Jenkinsfile. The pipeline validates and plans, then waits for manual
approval before applying the saved plan. Configure a remote Terraform backend
for reliable state persistence across builds. It does not store AWS credentials
in the repository.
