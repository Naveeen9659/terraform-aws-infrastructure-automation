variable "vpc_cidr" {
  description = "CIDR block for the project VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for the two public subnets"
  type        = list(string)

  validation {
    condition     = length(var.public_subnet_cidrs) == 2
    error_message = "Exactly two public subnet CIDR blocks must be provided."
  }
}

variable "environment" {
  description = "Deployment environment name"
  type        = string
}
