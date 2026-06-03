variable "cluster_name" {
  type        = string
  description = "Name of the EKS cluster"
}

variable "cluster_version" {
  type        = string
  default     = "1.27"
  description = "Kubernetes version for the EKS cluster"
}

variable "subnet_ids" {
  type        = list(string)
  description = "Subnet IDs for the EKS control plane and node group"
}

variable "node_group_name" {
  type        = string
  default     = "default-node-group"
  description = "Name of the EKS managed node group"
}

variable "node_group_instance_types" {
  type        = list(string)
  default     = ["t3.medium"]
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

variable "node_group_capacity_type" {
  type        = string
  default     = "ON_DEMAND"
  description = "Capacity type for the EKS node group (ON_DEMAND or SPOT)"
}
