variable "cidr_block" {
  type        = string
  description = "this is vpc cidr block"

}

variable "instance_tenancy" {
  type        = string
  description = "this is instance tenancy of vpc"

}

variable "Name" {
  type        = string
  description = "this is name of the vpc"
}

variable "pvt_subnet_cidr_block" {
  type        = string
  description = "this is pvt subnet cidr block"
}

variable "pvt_subnet_availability_zone" {
  type        = string
  description = "this is pvt subnet availability zone"
}

variable "pvt_subnet_Name" {
  type        = string
  description = "this is pvt subnet name"
}

variable "pub_subnet_cidr_block" {
  type        = string
  description = "this is pub subnet cidr block"
}

variable "pub_subnet_availability_zone" {
  type        = string
  description = "this is pub subnet availability zone"
}

variable "pub_subnet_Name" {
  type        = string
  description = "this is pub subnet name"
}

variable "igw_availability_zone" {
  type        = string
  description = "this is igw availability zone"
}

variable "igw_Name" {
  type        = string
  description = "this is igw name"
}


variable "route_table_Name" {
  type        = string
  description = "this is route table name"
}

variable "route_cidr_block" {
  type        = string
  description = "this is route cidr block"
}

variable "eip_Name" {
  type        = string
  description = "this is elastic ip name"
}

variable "nat_gateway_Name" {
  type        = string
  description = "this is nat gateway name"
}


variable "sg_name" {
  type        = string
  description = "this is security group name"
}

variable "sg_description" {
  type        = string
  description = "this is security group description"
}

variable "sg_ingress_port" {
  type        = number
  description = "this is security group ingress port"
}

variable "ami_id" {
  type        = string
  description = "this is ami id for ec2 instance"
}

variable "instance_type" {
  type        = string
  description = "this is ec2 instance type"
}

variable "key_name" {
  type        = string
  description = "this is key pair name"
}

variable "instance_Name" {
  type        = string
  description = "this is ec2 instance name"
}

variable "cluster_name" {
  type        = string
  description = "Name of the EKS cluster"
}

variable "cluster_version" {
  type        = string
  default     = "1.33"
  description = "Kubernetes version for the EKS cluster"
}

variable "node_group_name" {
  type        = string
  default     = "default-node-group"
  description = "Name of the EKS managed node group"
}

variable "node_group_instance_types" {
  type        = list(string)
  default     = ["t3.small"]
  description = "EC2 instance types for the EKS node group"
}

variable "node_group_desired_size" {
  type        = number
  default     = 2
  description = "Desired number of nodes in the EKS node group"
}

variable "node_group_min_size" {
  type        = number
  default     = 1
  description = "Minimum number of nodes in the EKS node group"
}

variable "node_group_max_size" {
  type        = number
  default     = 3
  description = "Maximum number of nodes in the EKS node group"
}

variable "node_group_disk_size" {
  type        = number
  default     = 20
  description = "Disk size in GiB for each EKS node"
}


