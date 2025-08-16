variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "ap-south-1"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.3.0/24"]
}

variable "azs" {
  description = "List of availability zones for public subnets"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "private_subnet_cidr" {
  description = "CIDR block for private subnet"
  type        = string
  default     = "10.0.2.0/24"
}


# ECR variables
variable "ecr_repo_name" {
  description = "Name of the ECR repository"
  type        = string
  default     = "my-repo"
}

variable "image_tag_mutability" {
  description = "Whether image tags can be overwritten. Options: MUTABLE, IMMUTABLE"
  type        = string
  default     = "MUTABLE"
}

variable "scan_on_push" {
  description = "Enable vulnerability scanning on image push"
  type        = bool
  default     = false
}


variable "app_name" { default = "my-flask-app" }
variable "app_port" { default = 8080 }
variable "ecr_image_uri" {
  description = "Full ECR image URI with tag"
  default = "590183744625.dkr.ecr.ap-south-1.amazonaws.com/my-repo:latest"
}