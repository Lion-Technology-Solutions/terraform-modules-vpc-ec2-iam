output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "ID of the created VPC."
}

output "public_subnet_ids" {
  value       = module.vpc.public_subnet_ids
  description = "IDs of the public subnets."
}

output "private_subnet_ids" {
  value       = module.vpc.private_subnet_ids
  description = "IDs of the private subnets."
}

output "ec2_instance_id" {
  value       = module.ec2.instance_id
  description = "ID of the created EC2 instance."
}

output "ec2_public_ip" {
  value       = module.ec2.public_ip
  description = "Public IP address of the EC2 instance."
}

output "iam_instance_profile" {
  value       = module.iam.instance_profile_name
  description = "IAM instance profile used by the EC2 instance."
}

output "iam_role_arn" {
  value       = module.iam.role_arn
  description = "ARN of the IAM role attached to the EC2 instance."
}
