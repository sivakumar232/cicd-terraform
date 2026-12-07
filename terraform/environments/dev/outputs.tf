output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "ID of the VPC"
}

output "alb_dns_name" {
  value       = module.alb.alb_dns_name
  description = "DNS name of the ALB for accessing the application"
}

output "alb_arn" {
  value       = module.alb.alb_arn
  description = "ARN of the ALB"
}

output "target_group_arn" {
  value       = module.alb.target_group_arn
  description = "ARN of the target group"
}

output "autoscaling_group_name" {
  value       = module.ec2.autoscaling_group_name
  description = "Name of the Auto Scaling Group"
}

output "app_security_group_id" {
  value       = module.security_groups.app_security_group_id
  description = "ID of the application security group"
}

output "alb_security_group_id" {
  value       = module.security_groups.alb_security_group_id
  description = "ID of the ALB security group"
}
