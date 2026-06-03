module "vpc" {
  source           = "./modules/VPC"
  cidr_block       = var.cidr_block
  instance_tenancy = var.instance_tenancy
  Name             = var.Name
}

module "subnets" {
  source                       = "./modules/Subnets"
  vpc_id                       = module.vpc.vpc_id
  pub_subnet_cidr_block        = var.pub_subnet_cidr_block
  pub_subnet_availability_zone = var.pub_subnet_availability_zone
  pub_subnet_Name              = var.pub_subnet_Name
  pvt_subnet_cidr_block        = var.pvt_subnet_cidr_block
  pvt_subnet_availability_zone = var.pvt_subnet_availability_zone
  pvt_subnet_Name              = var.pvt_subnet_Name
}

module "network" {
  source            = "./modules/Network"
  vpc_id            = module.vpc.vpc_id
  public_subnet_id  = module.subnets.public_subnet_id
  private_subnet_id = module.subnets.private_subnet_id
  igw_Name          = var.igw_Name
  route_table_Name  = var.route_table_Name
  route_cidr_block  = var.route_cidr_block
  eip_Name          = var.eip_Name
  nat_gateway_Name  = var.nat_gateway_Name
}

module "security" {
  source          = "./modules/Security"
  vpc_id          = module.vpc.vpc_id
  sg_name         = var.sg_name
  sg_description  = var.sg_description
  sg_ingress_port = var.sg_ingress_port
}

module "instance" {
  source            = "./modules/Instance"
  subnet_id         = module.subnets.public_subnet_id
  security_group_id = module.security.security_group_id
  ami_id            = var.ami_id
  instance_type     = var.instance_type
  key_name          = var.key_name
  instance_Name     = var.instance_Name
}

module "eks" {
  source = "./modules/EKS"

  cluster_name              = var.cluster_name
  cluster_version           = var.cluster_version
  subnet_ids                = [module.subnets.public_subnet_id, module.subnets.private_subnet_id]
  node_group_name           = var.node_group_name
  node_group_instance_types = var.node_group_instance_types
  node_group_desired_size   = var.node_group_desired_size
  node_group_min_size       = var.node_group_min_size
  node_group_max_size       = var.node_group_max_size
  node_group_disk_size      = var.node_group_disk_size
}

