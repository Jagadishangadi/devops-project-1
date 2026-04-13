variable "region" {
  description = "AWS region to deploy into"
  default     = "ap-south-1"
}

variable "app_name" {
  description = "Name prefix applied to every AWS resource"
  default     = "devops-project1"
}

variable "instance_type" {
  description = "EC2 instance type — t2.micro is free tier eligible"
  default     = "t2.micro"
}

variable "min_instances" {
  description = "Minimum number of EC2 instances in the Auto Scaling Group"
  default     = 1
}

variable "max_instances" {
  description = "Maximum number of EC2 instances in the Auto Scaling Group"
  default     = 4
}

variable "desired_instances" {
  description = "How many instances to start with"
  default     = 2
}

variable "scale_up_cpu" {
  description = "CPU % that triggers a scale-up event"
  default     = 70
}

variable "scale_down_cpu" {
  description = "CPU % that triggers a scale-down event"
  default     = 30
}
