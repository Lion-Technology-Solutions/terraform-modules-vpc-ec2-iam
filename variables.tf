variable "region" {
  type        = string
  description = "AWS region for resource creation."
  default     = "us-east-1"
}

variable "environment" {
  type        = string
  description = "Deployment environment name."
  default     = "dev"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC."
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "List of CIDR blocks for public subnets."
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  type        = list(string)
  description = "List of CIDR blocks for private subnets."
  default     = ["10.0.101.0/24", "10.0.102.0/24"]
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type."
  default     = "t3.micro"
}

variable "key_name" {
  type        = string
  description = "Optional EC2 key pair name for SSH access."
  default     = ""
}

variable "allowed_ssh_cidr" {
  type        = string
  description = "CIDR block permitted to connect over SSH."
  default     = "0.0.0.0/0"
}

variable "ami_id" {
  type        = string
  description = "Optional AMI ID to use for the EC2 instance. If empty, Amazon Linux 2 is used."
  default     = ""
}

variable "tags" {
  type        = map(string)
  description = "Common tags applied to all resources."
  default = {
    ManagedBy = "Terraform"
    Client  = "mtn-lagos"
  }
}
