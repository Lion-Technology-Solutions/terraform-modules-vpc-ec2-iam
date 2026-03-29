output "instance_id" {
  value       = aws_instance.this.id
  description = "ID of the created EC2 instance."
}

output "public_ip" {
  value       = aws_instance.this.public_ip
  description = "Public IP address assigned to the EC2 instance."
}

output "security_group_id" {
  value       = aws_security_group.instance.id
  description = "Security group ID attached to the EC2 instance."
}
