variable "app_name" {}
variable "app_port" {}
variable "ecr_image_uri" {}
variable "vpc_id" {}
variable "public_subnets" { type = list(string) }
