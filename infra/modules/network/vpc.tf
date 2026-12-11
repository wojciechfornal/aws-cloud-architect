data "aws_region" "current" {}

resource "aws_vpc" "this" {

  cidr_block = var.vpc_cidr

  tags = {
    Name = var.vpc_name
  }

}

resource "aws_internet_gateway" "this" {

  vpc_id = aws_vpc.this.id

  tags = {
    Name = var.igw_name
  }

}