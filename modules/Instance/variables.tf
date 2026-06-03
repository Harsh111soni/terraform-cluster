variable "subnet_id" {
  type        = string
  description = "Subnet id for EC2 instance"
}

variable "security_group_id" {
  type        = string
  description = "Security group id for EC2 instance"
}

variable "ami_id" {
  type        = string
  description = "EC2 AMI id"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
}

variable "key_name" {
  type        = string
  description = "EC2 key pair name"
}

variable "instance_Name" {
  type        = string
  description = "EC2 instance name tag"
}
