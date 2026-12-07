variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "subnet_ids" {
  type        = list(string)
  description = "List of private subnet IDs"
}

variable "security_group_ids" {
  type        = list(string)
  description = "List of security group IDs"
}

variable "iam_instance_profile_name" {
  type        = string
  description = "Name of the IAM instance profile"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "EC2 instance type"
}

variable "ami_id" {
  type        = string
  description = "AMI ID for the EC2 instances"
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

variable "min_size" {
  type        = number
  default     = 1
  description = "Minimum number of instances in ASG"
}

variable "max_size" {
  type        = number
  default     = 2
  description = "Maximum number of instances in ASG"
}

variable "desired_capacity" {
  type        = number
  default     = 1
  description = "Desired number of instances in ASG"
}

variable "app_port" {
  type        = number
  default     = 5000
  description = "Application port"
}

variable "health_check_path" {
  type        = string
  default     = "/health"
  description = "Health check path"
}

variable "key_name" {
  type        = string
  default     = ""
  description = "EC2 key pair name (optional)"
}

variable "user_data" {
  type        = string
  description = "User data script for EC2 instances"
}