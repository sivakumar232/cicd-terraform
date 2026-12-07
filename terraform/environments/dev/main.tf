# Dev Environment - Terraform Configuration
# Provisions infrastructure for the Python backend in the dev environment.
# Variables live in variables.tf, outputs live in outputs.tf.

terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Latest Amazon Linux 2023 AMI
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

              curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
              unzip awscliv2.zip
              ./aws/install

              aws ecr get-login-password --region ${var.aws_region} | docker login --username AWS --password-stdin $(aws sts get-caller-identity --query Account --output text).dkr.ecr.${var.aws_region}.amazonaws.com

              docker pull $(aws sts get-caller-identity --query Account --output text).dkr.ecr.${var.aws_region}.amazonaws.com/ci-cd-backend:latest || true
              docker run -d -p 5000:5000 \
                -e APP_NAME=ci-cd-demo-backend \
                -e APP_VERSION=latest \
                -e ENVIRONMENT=dev \
                -e PORT=5000 \
                --name ci-cd-backend \
                --restart always \
                $(aws sts get-caller-identity --query Account --output text).dkr.ecr.${var.aws_region}.amazonaws.com/ci-cd-backend:latest || true
              EOF
}

# Module: VPC
module "vpc" {
  source = "../../modules/vpc"

  environment          = var.environment
  common_tags          = var.common_tags
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

# Module: Security Groups
module "security_groups" {
  source = "../../modules/security_groups"

  environment = var.environment
  common_tags = var.common_tags
  vpc_id      = module.vpc.vpc_id
  app_port    = var.app_port
  ssh_cidr    = var.ssh_cidr
}

# Module: IAM
module "iam" {
  source = "../../modules/iam"

  environment = var.environment
  common_tags = var.common_tags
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

  environment        = var.environment
  common_tags        = var.common_tags
  vpc_id             = module.vpc.vpc_id
  subnet_ids         = module.vpc.public_subnet_ids
  security_group_ids = [module.security_groups.alb_security_group_id]
  target_port        = var.app_port
  health_check_path  = "/health"
}
