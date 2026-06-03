resource "aws_internet_gateway" "harsh_igw" {
  vpc_id = var.vpc_id
  tags = {
    Name = var.igw_Name
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = var.vpc_id
  route {
    cidr_block = var.route_cidr_block
    gateway_id = aws_internet_gateway.harsh_igw.id
  }
  tags = {
    Name = var.route_table_Name
  }
}

resource "aws_route_table_association" "public_rta" {
  subnet_id      = var.public_subnet_id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table" "private_rt" {
  vpc_id = var.vpc_id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.harsh_nat_gw.id
  }
  tags = {
    Name = "${var.route_table_Name}-private"
  }
}

resource "aws_route_table_association" "private_rta" {
  subnet_id      = var.private_subnet_id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_eip" "harsh_eip" {
  tags = {
    Name = var.eip_Name
  }
}

resource "aws_nat_gateway" "harsh_nat_gw" {
  allocation_id = aws_eip.harsh_eip.id
  subnet_id     = var.public_subnet_id
  tags = {
    Name = var.nat_gateway_Name
  }
  depends_on = [
    aws_internet_gateway.harsh_igw
  ]
}
