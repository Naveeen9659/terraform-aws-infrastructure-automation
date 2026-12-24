output "vpc_id" {
  description = "ID of the project VPC"
  value       = module.networking.vpc_id
}

output "vpc_cidr" {
  description = "CIDR block of the project VPC"
  value       = module.networking.vpc_cidr
}

output "public_subnet_ids" {
  description = "IDs of the two public subnets"
  value       = module.networking.public_subnet_ids
}

output "availability_zones" {
  description = "Availability Zones used by the public subnets"
  value       = module.networking.public_subnet_availability_zones
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = module.networking.internet_gateway_id
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = module.networking.public_route_table_id
}

output "security_group_id" {
  description = "ID of the web server security group"
  value       = module.compute.security_group_id
}

output "iam_role_name" {
  description = "Name of the EC2 IAM role"
  value       = module.compute.iam_role_name
}

output "instance_profile_name" {
  description = "Name of the EC2 instance profile"
  value       = module.compute.instance_profile_name
}

output "ec2_instance_id" {
  description = "ID of the EC2 web server"
  value       = module.compute.instance_id
}

output "elastic_ip" {
  description = "Elastic IP address of the web server"
  value       = module.compute.public_ip
}

output "application_url" {
  description = "URL of the deployed web application"
  value       = module.compute.application_url
}
