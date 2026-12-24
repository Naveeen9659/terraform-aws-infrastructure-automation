variable "aws_region" {
  description = "AWS region for the Terraform state bucket"
  type        = string
  default     = "ap-south-1"
}

variable "aws_profile" {
  description = "Local AWS CLI SSO profile used for bootstrap"
  type        = string
  default     = "project03"
}

variable "bucket_prefix" {
  description = "Prefix for the globally unique Terraform state bucket"
  type        = string
  default     = "project03-terraform-state"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "project03"
}
