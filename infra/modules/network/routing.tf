// ----------------------------------------------------------------------
// Route Tables
// ----------------------------------------------------------------------

resource "aws_route_table" "public" {

  vpc_id = aws_vpc.this.id

  tags = {
    Name = var.public_route_table_name
    Tier = "public"
  }

}

resource "aws_route_table" "private" {

  vpc_id = aws_vpc.this.id

  tags = {
    Name = var.private_route_table_name
    Tier = "private"
  }

}

// ----------------------------------------------------------------------
// Routes
// ----------------------------------------------------------------------

resource "aws_route" "public" {

  for_each = var.public_routes

  route_table_id         = aws_route_table.public.id
  destination_cidr_block = each.value.destination_cidr_block
  gateway_id             = each.value.target == "igw" ? aws_internet_gateway.this.id : null

}

resource "aws_route" "private" {

  for_each = var.private_routes

  route_table_id         = aws_route_table.private.id
  destination_cidr_block = each.value.destination_cidr_block
  gateway_id             = each.value.target == "vgw" ? aws_vpn_gateway.this[0].id : null

}

// ----------------------------------------------------------------------
// Routing Associations
// ----------------------------------------------------------------------

resource "aws_route_table_association" "public" {

  for_each = aws_subnet.public

  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id

}

resource "aws_route_table_association" "private" {

  for_each = aws_subnet.private

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private.id

}