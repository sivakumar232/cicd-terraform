variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "subnet_ids" {
  type        = list(string)
  description = "List of public subnet IDs for the ALB"
}

variable "security_group_ids" {
  type        = list(string)
  description = "List of security group IDs for the ALB"
}

variable "target_port" {
  type        = number
  default     = 5000
  description = "Port on which the backend application listens"
}

variable "health_check_path" {
  type        = string
  default     = "/health"
  description = "Health check path for target group"
}

variable "environment" {
  type        = string
  description = "Environment name (dev/staging/prod)"
}

variable "common_tags" {
  type        = map(string)
  default     = {}
  description = "Common tags"
}