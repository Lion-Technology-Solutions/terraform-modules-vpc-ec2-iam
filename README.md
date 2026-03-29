# Terraform AWS Modules

This repository contains a root Terraform configuration plus reusable AWS modules for:

- `vpc` — creates a VPC, public/private subnets, an Internet Gateway, and a public route table
- `iam` — creates an EC2 IAM role, instance profile, and attaches the AmazonSSM managed instance policy
- `ec2` — creates a security group and an EC2 instance using the IAM instance profile

## Structure

- `main.tf` — root module wiring the submodules together
- `variables.tf` — root module input variable definitions
- `outputs.tf` — root module outputs
- `versions.tf` — Terraform provider and version requirements
- `vpc/` — VPC module
- `iam/` — IAM module
- `ec2/` — EC2 module

## Requirements

- Terraform 1.5.0 or later
- AWS provider `~> 5.0`
- AWS credentials configured in the environment or shared credentials file

## Usage

1. Initialize Terraform:

   ```bash
   terraform init
   ```

2. Validate the configuration:

   ```bash
   terraform validate
   ```

3. Review the execution plan:

   ```bash
   terraform plan
   ```

4. Apply the configuration:

   ```bash
   terraform apply
   ```

## Root module variables

- `region` — AWS region for resource creation
- `environment` — deployment environment name
- `vpc_cidr` — CIDR block for the VPC
- `public_subnet_cidrs` — list of CIDRs for public subnets
- `private_subnet_cidrs` — list of CIDRs for private subnets
- `instance_type` — EC2 instance type
- `key_name` — optional EC2 key pair name
- `allowed_ssh_cidr` — CIDR range allowed for SSH access
- `ami_id` — optional AMI ID; defaults to Amazon Linux 2 when empty
- `tags` — map of tags applied to resources

## Notes

- The `ec2` module uses the first public subnet created by the `vpc` module.
- The `iam` module creates an instance profile and attaches it to the EC2 instance.
- Adjust `public_subnet_cidrs` and `private_subnet_cidrs` as needed for your network design.

## Cleanup

To destroy all resources created by this configuration:

```bash
terraform destroy
```
