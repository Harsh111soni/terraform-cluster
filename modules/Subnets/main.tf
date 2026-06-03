resource "aws_subnet" "public" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.pub_subnet_cidr_block
  availability_zone       = var.pub_subnet_availability_zone
  map_public_ip_on_launch = true

  tags = {
    Name = var.pub_subnet_Name
  }
}

resource "aws_subnet" "private" {
  vpc_id            = var.vpc_id
  cidr_block        = var.pvt_subnet_cidr_block
  availability_zone = var.pvt_subnet_availability_zone

  tags = {
    Name = var.pvt_subnet_Name
  }
}
