output "internet_gateway_id" {
  description = "ID of the internet gateway"
  value       = aws_internet_gateway.harsh_igw.id
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = aws_route_table.public_rt.id
}

output "private_route_table_id" {
  description = "ID of the private route table"
  value       = aws_route_table.private_rt.id
}

output "elastic_ip_id" {
  description = "ID of the elastic IP"
  value       = aws_eip.harsh_eip.id
}

output "nat_gateway_id" {
  description = "ID of the nat gateway"
  value       = aws_nat_gateway.harsh_nat_gw.id
}
