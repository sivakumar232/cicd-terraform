variable "environment" {
  type        = string
  description = "Environment name"
}

variable "common_tags" {
  type        = map(string)
  default     = {}
  description = "Common tags"
}

variable "ecr_repository_arn" {
  type        = string
  default     = ""
  description = "ARN of the ECR repository (optional)"
}