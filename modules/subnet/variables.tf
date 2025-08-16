variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
}

variable "azs" {
  description = "List of availability zones"
  type        = list(string)
}

variable "private_subnet_cidr" {
  type        = string
  description = "CIDR for private subnet"
}

variable "az1" {
  type        = string
  description = "Availability zone for public subnet"
}

variable "az2" {
  type        = string
  description = "Availability zone for private subnet"
}

variable "igw_id" {
  type        = string
  description = "Internet Gateway ID"
}
