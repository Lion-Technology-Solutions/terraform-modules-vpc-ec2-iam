variable "environment" {
  type        = string
  description = "Deployment environment identifier for naming IAM resources."
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to IAM resources."
  default     = {}
}
