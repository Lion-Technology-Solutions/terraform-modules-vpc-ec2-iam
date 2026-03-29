output "role_arn" {
  value       = aws_iam_role.ec2.arn
  description = "ARN of the EC2 IAM role."
}

output "instance_profile_name" {
  value       = aws_iam_instance_profile.ec2.name
  description = "IAM instance profile name for EC2 instances."
}
