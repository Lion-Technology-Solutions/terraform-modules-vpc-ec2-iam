variable "vpc_id" {
  type        = string
  description = "ID of the VPC to launch the EC2 instance into."
}

variable "public_subnet_id" {
  type        = string
  description = "Subnet ID for the EC2 instance."
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "EC2 instance type."
}

variable "key_name" {
  type        = string
  default     = ""
  description = "Name of an existing EC2 key pair for SSH access."
}

variable "allowed_ssh_cidr" {
  type        = string
  default     = "0.0.0.0/0"
  description = "CIDR block allowed to connect to the instance via SSH."
}

variable "iam_instance_profile" {
  type        = string
  description = "IAM instance profile to attach to the EC2 instance."
}

variable "ami_id" {
  type        = string
  default     = ""
  description = "Optional AMI ID to use for the EC2 instance. If empty, Amazon Linux 2 is used."
}

variable "environment" {
  type        = string
  description = "Deployment environment identifier."
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the EC2 instance and security group."
  default     = {}
}
