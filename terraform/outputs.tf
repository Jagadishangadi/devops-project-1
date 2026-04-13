output "app_url" {
  description = "Open this URL in your browser to see the app"
  value       = "http://${aws_lb.web.dns_name}"
}

output "alb_dns_name" {
  description = "Raw ALB DNS name"
  value       = aws_lb.web.dns_name
}

output "asg_name" {
  description = "Auto Scaling Group name — use in AWS Console to watch scaling"
  value       = aws_autoscaling_group.web.name
}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "ami_used" {
  description = "Amazon Linux 2 AMI ID that was used"
  value       = data.aws_ami.amazon_linux.id
}
