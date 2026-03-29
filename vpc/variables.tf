variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC."
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDR blocks for public subnets."
}

variable "private_subnet_cidrs" {
  type        = list(string)
  description = "CIDR blocks for private subnets."
}

variable "environment" {
  type        = string
  description = "Deployment environment name."
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to VPC resources."
  default     = {}
}
