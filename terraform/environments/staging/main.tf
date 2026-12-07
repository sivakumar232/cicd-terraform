# Staging Environment - Terraform Configuration
# Mirrors production configuration for testing before promotion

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
  default     = "staging"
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
    Environment = "staging"
  }
}

variable "vpc_cidr" {
  type        = string
  default     = "10.1.0.0/16"
}

variable "availability_zones" {
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
}

variable "public_subnet_cidrs" {
  type        = list(string)
  default     = ["10.1.1.0/24", "10.1.2.0/24", "10.1.3.0/24"]
}

variable "private_subnet_cidrs" {
  type        = list(string)
  default     = ["10.1.10.0/24", "10.1.20.0/24", "10.1.30.0/24"]
}

variable "instance_type" {
  type        = string
  default     = "t3.small"
}

variable "ami_id" {
  type        = string
  description = "AMI ID for EC2 instances"
}

variable "app_port" {
  type        = number
  default     = 5000
}

variable "min_size" {
  type        = number
  default     = 2
}

variable "max_size" {
  type        = number
  default     = 4
}

variable "desired_capacity" {
  type        = number
  default     = 2
}

variable "ssh_cidr" {
  type        = string
  default     = "0.0.0.0/0"
}

variable "key_name" {
  type        = string
  default     = ""
}

provider "aws" {
  region = var.aws_region
}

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

locals {
  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install -y docker
              systemctl start docker
              systemctl enable docker
              usermod -a -G docker ec2-user

              curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
              unzip awscliv2.zip
              ./aws/install

              aws ecr get-login-password --region ${var.aws_region} | docker login --username AWS --password-stdin $(aws sts get-caller-identity --query Account --output text).dkr.ecr.${var.aws_region}.amazonaws.com

              docker pull $(aws sts get-caller-identity --query Account --output text).dkr.ecr.${var.aws_region}.amazonaws.com/ci-cd-backend:latest
              docker run -d -p 5000:5000 \
                -e APP_NAME=ci-cd-demo-backend \
                -e APP_VERSION=latest \
                -e ENVIRONMENT=staging \
                -e PORT=5000 \
                --name ci-cd-backend \
                --restart always \
                $(aws sts get-caller-identity --query Account --output text).dkr.ecr.${var.aws_region}.amazonaws.com/ci-cd-backend:latest
              EOF
}

module "vpc" {
  source = "../../modules/vpc"

  environment           = var.environment
  common_tags           = var.common_tags
  vpc_cidr              = var.vpc_cidr
  availability_zones    = var.availability_zones
  public_subnet_cidrs   = var.public_subnet_cidrs
  private_subnet_cidrs  = var.private_subnet_cidrs
}

module "security_groups" {
  source = "../../modules/security_groups"

  environment      = var.environment
  common_tags      = var.common_tags
  vpc_id           = module.vpc.vpc_id
  app_port         = var.app_port
  ssh_cidr         = var.ssh_cidr
}

module "iam" {
  source = "../../modules/iam"

  environment   = var.environment
  common_tags   = var.common_tags
}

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

output "alb_dns_name" {
  value       = module.alb.alb_dns_name
  description = "DNS name of the ALB for accessing the application"
}

output "autoscaling_group_name" {
  value = module.ec2.autoscaling_group_name
}