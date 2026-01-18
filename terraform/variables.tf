variable "region" {
  description = "The AWS REGION"
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t2.micro" # Free tier eligible
}

variable "ami_id" {
  description = "The AMI ID for the EC2 instance"
  default     = "ami-0ecb62995f68bb549" # Update to your region
}

variable "key_name" {
  description = "The name of the key pair for EC2 instances"
  default="yourkey" # Replace with your actual key pair name
}

variable "db_password" {
  description = "RDS admin password"
  type        = string
  sensitive   = true
  default     = "Password123" # Use a strong password in production
}
