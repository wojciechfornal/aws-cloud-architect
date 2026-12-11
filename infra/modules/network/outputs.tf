output "vpc_id" {

  description = "ID of the created VPC"
  value       = aws_vpc.this.id

}

output "vpc_cidr_block" {

  description = "CIDR block of the created VPC"
  value       = aws_vpc.this.cidr_block

}

output "public_subnet_ids" {

  description = "Map of public subnet keys to subnet IDs."
  value       = { for k, s in aws_subnet.public : k => s.id }

}

output "private_subnet_ids" {

  description = "Map of private subnet keys to subnet IDs."
  value       = { for k, s in aws_subnet.private : k => s.id }

}

output "public_route_table_id" {

  description = "ID of the public route table"
  value       = aws_route_table.public.id

}

output "internet_gateway_id" {

  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.this.id

}