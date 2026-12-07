# Backend bootstrap variables
# See main.tf for full documentation

variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "AWS region for backend resources"
}

variable "state_bucket_name" {
  type        = string
  description = "Name of the S3 bucket for Terraform state (must be globally unique)"
}

variable "dynamodb_table_name" {
  type        = string
  default     = "terraform-lock-table"
  description = "Name of the DynamoDB table for state locking"
}

variable "common_tags" {
  type        = map(string)
  default     = {}
  description = "Common tags applied to all resources"
}