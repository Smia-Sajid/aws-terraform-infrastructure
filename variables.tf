variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefix used to name and tag every resource."
  type        = string
  default     = "devops-portfolio"
}

variable "instance_type" {
  description = "EC2 instance type. t2.micro is Free Tier eligible."
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  description = "Name of an existing EC2 key pair for SSH. Leave empty to skip SSH access."
  type        = string
  default     = ""
}

variable "my_ip" {
  description = "Your IP in CIDR form, allowed to SSH to the instance. Set to your own IP — 0.0.0.0/0 means anyone can try."
  type        = string
  default     = "0.0.0.0/0"
}
