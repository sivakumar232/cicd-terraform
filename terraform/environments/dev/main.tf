# Dev Environment - Terraform Configuration
# Provisions infrastructure for the Python backend in the dev environment

terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Environment name"
}

variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "AWS region"
}

variable "common_tags" {
  type        = map(string)
  default = {
    Project   = "ci-cd-terraform-aws"
    ManagedBy = "terraform"
    Owner     = "platform-team"
    Environment = "dev"
  }
  description = "Common tags applied to all resources"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "CIDR block for the VPC"
}

variable "availability_zones" {
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
  description = "Availability zones for dev"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
  description = "Public subnet CIDRs"
}

variable "private_subnet_cidrs" {
  type        = list(string)
  default     = ["10.0.10.0/24", "10.0.20.0/24"]
  description = "Private subnet CIDRs"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "EC2 instance type for dev"
}

variable "ami_id" {
  type        = string
  description = "AMI ID for EC2 instances (Amazon Linux 2023)"
}

variable "app_port" {
  type        = number
  default     = 5000
  description = "Application port"
}

variable "min_size" {
  type        = number
  default     = 1
  description = "ASG minimum size"
}

variable "max_size" {
  type        = number
  default     = 2
  description = "ASG maximum size"
}

variable "desired_capacity" {
  type        = number
  default     = 1
  description = "ASG desired capacity"
}

variable "ssh_cidr" {
  type        = string
  default     = "0.0.0.0/0"
  description = "SSH access CIDR"
}

variable "key_name" {
  type        = string
  default     = ""
  description = "EC2 key pair name"
}

provider "aws" {
  region = var.aws_region
}

# Data: Get latest Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

# User data script for EC2 instances
locals {
  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install -y docker
              systemctl start docker
              systemctl enable docker
              usermod -a -G docker ec2-user

              # Install AWS CLI v2
              curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
              unzip awscliv2.zip
              ./aws/install

              # Login to ECR
              aws ecr get-login-password --region ${var.aws_region} | docker login --username AWS --password-stdin $(aws sts get-caller-identity --query Account --output text).dkr.ecr.${var.aws_region}.amazonaws.com

              # Pull and run the backend container
              docker pull $(aws sts get-caller-identity --query Account --output text).dkr.ecr.${var.aws_region}.amazonaws.com/ci-cd-backend:latest
              docker run -d -p 5000:5000 \
                -e APP_NAME=ci-cd-demo-backend \
                -e APP_VERSION=latest \
                -e ENVIRONMENT=dev \
                -e PORT=5000 \
                --name ci-cd-backend \
                --restart always \
                $(aws sts get-caller-identity --query Account --output text).dkr.ecr.${var.aws_region}.amazonaws.com/ci-cd-backend:latest
              EOF
}

# Module: VPC
module "vpc" {
  source = "../../modules/vpc"

  environment           = var.environment
  common_tags           = var.common_tags
  vpc_cidr              = var.vpc_cidr
  availability_zones    = var.availability_zones
  public_subnet_cidrs   = var.public_subnet_cidrs
  private_subnet_cidrs  = var.private_subnet_cidrs
}

# Module: Security Groups
module "security_groups" {
  source = "../../modules/security_groups"

  environment      = var.environment
  common_tags      = var.common_tags
  vpc_id           = module.vpc.vpc_id
  app_port         = var.app_port
  ssh_cidr         = var.ssh_cidr
}

# Module: IAM
module "iam" {
  source = "../../modules/iam"

  environment   = var.environment
  common_tags   = var.common_tags
}

# Module: EC2
module "ec2" {
  source = "../../modules/ec2"

  environment               = var.environment
  common_tags               = var.common_tags
  vpc_id                    = module.vpc.vpc_id
  subnet_ids                = module.vpc.private_subnet_ids
  security_group_ids        = [module.security_groups.app_security_group_id]
  iam_instance_profile_name = module.iam.ec2_instance_profile_name
  instance_type             = var.instance_type
  ami_id                    = data.aws_ami.amazon_linux.id
  app_port                  = var.app_port
  min_size                  = var.min_size
  max_size                  = var.max_size
  desired_capacity          = var.desired_capacity
  key_name                  = var.key_name
  user_data                 = local.user_data
}

# Module: ALB
module "alb" {
  source = "../../modules/alb"

  environment       = var.environment
  common_tags       = var.common_tags
  vpc_id            = module.vpc.vpc_id
  subnet_ids        = module.vpc.public_subnet_ids
  security_group_ids = [module.security_groups.alb_security_group_id]
  target_port       = var.app_port
  health_check_path = "/health"
}

# Outputs
output "vpc_id" {
  value = module.vpc.vpc_id
}

output "alb_dns_name" {
  value       = module.alb.alb_dns_name
  description = "DNS name of the ALB for accessing the application"
}

output "alb_arn" {
  value = module.alb.alb_arn
}

output "target_group_arn" {
  value = module.alb.target_group_arn
}

output "autoscaling_group_name" {
  value = module.ec2.autoscaling_group_name
}

output "app_security_group_id" {
  value = module.security_groups.app_security_group_id
}

output "alb_security_group_id" {
  value = module.security_groups.alb_security_group_id
}