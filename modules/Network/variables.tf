variable "vpc_id" {
  type        = string
  description = "VPC id for internet gateway and route table"
}

variable "public_subnet_id" {
  type        = string
  description = "Public subnet id for route association and nat gateway"
}

variable "private_subnet_id" {
  type        = string
  description = "Private subnet id for private route table association"
}

variable "igw_Name" {
  type        = string
  description = "Internet gateway tag name"
}

variable "route_table_Name" {
  type        = string
  description = "Route table tag name"
}

variable "route_cidr_block" {
  type        = string
  description = "Route destination CIDR block"
}

variable "eip_Name" {
  type        = string
  description = "Elastic IP tag name"
}

variable "nat_gateway_Name" {
  type        = string
  description = "NAT gateway tag name"
}
