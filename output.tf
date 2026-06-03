output "vpc_id" {
  description = "this is my vpc id"
  value       = module.vpc.vpc_id
}

output "public_subnet_id" {
  description = "this is my public subnet id"
  value       = module.subnets.public_subnet_id
}

output "private_subnet_id" {
  description = "this is my private subnet id"
  value       = module.subnets.private_subnet_id
}

output "internet_gateway_id" {
  description = "this is my internet gateway id"
  value       = module.network.internet_gateway_id
}

output "public_route_table_id" {
  description = "this is my public route table id"
  value       = module.network.public_route_table_id
}

output "private_route_table_id" {
  description = "this is my private route table id"
  value       = module.network.private_route_table_id
}

output "elastic_ip_id" {
  description = "this is my elastic ip id"
  value       = module.network.elastic_ip_id
}

output "nat_gateway_id" {
  description = "this is my nat gateway id"
  value       = module.network.nat_gateway_id
}

output "security_group_id" {
  description = "this is my security group id"
  value       = module.security.security_group_id
}

output "instance_id" {
  description = "this is my ec2 instance id"
  value       = module.instance.instance_id
}






