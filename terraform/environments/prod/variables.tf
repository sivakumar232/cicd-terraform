variable "environment" {
  type        = string
  default     = "prod"
  description = "Environment name"
}

variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "AWS region"
}

variable "common_tags" {
  type = map(string)
  default = {
    Project     = "ci-cd-terraform-aws"
    ManagedBy   = "terraform"
    Owner       = "platform-team"
    Environment = "prod"
  }
  description = "Common tags"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.2.0.0/16"
  description = "CIDR block for the VPC"
}

variable "availability_zones" {
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
  description = "Availability zones for prod"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  default     = ["10.2.1.0/24", "10.2.2.0/24", "10.2.3.0/24"]
  description = "Public subnet CIDRs"
}

variable "private_subnet_cidrs" {
  type        = list(string)
  default     = ["10.2.10.0/24", "10.2.20.0/24", "10.2.30.0/24"]
  description = "Private subnet CIDRs"
}

variable "instance_type" {
  type        = string
  default     = "t3.medium"
  description = "EC2 instance type for prod"
}

variable "app_port" {
  type        = number
  default     = 5000
  description = "Application port"
}

variable "min_size" {
  type        = number
  default     = 3
  description = "ASG minimum size"
}

variable "max_size" {
  type        = number
  default     = 10
  description = "ASG maximum size"
}

variable "desired_capacity" {
  type        = number
  default     = 3
  description = "ASG desired capacity"
}

variable "ssh_cidr" {
  type        = string
  default     = "10.0.0.0/8"
  description = "SSH access CIDR"
}

variable "key_name" {
  type        = string
  default     = ""
  description = "EC2 key pair name"
}
