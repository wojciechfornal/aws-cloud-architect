resource "aws_vpn_gateway" "this" {

  count = var.enable_vpn ? 1 : 0

  vpc_id = aws_vpc.this.id

  tags = {
    Name = var.vgw_name
  }

}