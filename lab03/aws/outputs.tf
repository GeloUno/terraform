output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.this.id
}

output "vpc_cidr_block" {
  description = "The CIDR block of the VPC"
  value       = aws_vpc.this.cidr_block
}

output "public_a_subnet_id" {
  description = "The ID of the PUBLIC subnet in availability zone A"
  value       = aws_subnet.public_a.id
}

output "public_b_subnet_id" {
  description = "The ID of the PUBLIC subnet in availability zone B"
  value       = aws_subnet.public_b.id
}

output "private_a_subnet_id" {
  description = "The ID of the PRIVATE subnet in availability zone A"
  value       = aws_subnet.private_a.id
}

output "private_b_subnet_id" {
  description = "The ID of the PRIVATE subnet in availability zone B"
  value       = aws_subnet.private_b.id
}

# router tables 

output "public_route_table_id" {
  description = "The ID of the PUBLIC route table"
  value       = aws_route_table.public.id
}

output "private_route_table_id" {
  description = "The ID of the PRIVATE route table"
  value       = aws_route_table.private.id
}

output "main_route_table_id" {
  description = "The ID of the MAIN route table"
  value       = aws_vpc.this.main_route_table_id
}

# internet gateway

output "internet_gateway_id" {
  description = "The ID of the internet gateway"
  value       = aws_internet_gateway.this.id
}
