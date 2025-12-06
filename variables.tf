variable "aws_region" {
  description = "The AWS region to deploy to"
  type        = string
  default     = "ap-southeast-1"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "go-blog"
}

variable "db_password" {
  description = "Password for the RDS database"
  type        = string
  sensitive   = true
}

variable "db_username" {
  description = "Username for the RDS database"
  type        = string
  default     = "gobloguser"
}

variable "app_image" {
  description = "Docker image for the go-blog application"
  type        = string
  default     = "goblog:latest" # Placeholder, user will likely need to update this or we use ECR
}

variable "app_port" {
  description = "Port the application runs on"
  type        = number
  default     = 8080
}
