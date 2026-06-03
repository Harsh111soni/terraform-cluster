variable "vpc_id" {
  type        = string
  description = "VPC id for the security group"
}

variable "sg_name" {
  type        = string
  description = "Security group name"
}

variable "sg_description" {
  type        = string
  description = "Security group description"
}

variable "sg_ingress_port" {
  type        = number
  description = "Security group ingress port"
}
