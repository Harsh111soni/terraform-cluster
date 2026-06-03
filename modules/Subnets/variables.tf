variable "vpc_id" {
  type        = string
  description = "ID of the VPC where subnets will be created"
}

variable "pub_subnet_cidr_block" {
  type        = string
  description = "Public subnet CIDR block"
}

variable "pub_subnet_availability_zone" {
  type        = string
  description = "Public subnet availability zone"
}

variable "pub_subnet_Name" {
  type        = string
  description = "Public subnet Name tag"
}

variable "pvt_subnet_cidr_block" {
  type        = string
  description = "Private subnet CIDR block"
}

variable "pvt_subnet_availability_zone" {
  type        = string
  description = "Private subnet availability zone"
}

variable "pvt_subnet_Name" {
  type        = string
  description = "Private subnet Name tag"
}
