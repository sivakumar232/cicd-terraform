output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "ID of the VPC"
}

output "alb_dns_name" {
  value       = module.alb.alb_dns_name
  description = "DNS name of the ALB for accessing the application"
}

output "autoscaling_group_name" {
  value       = module.ec2.autoscaling_group_name
  description = "Name of the Auto Scaling Group"
}
