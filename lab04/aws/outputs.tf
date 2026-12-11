output "vpc_id" { value = aws_vpc.this.id }
output "vpc_cidr_block" { value = aws_vpc.this.cidr_block }
output "public_a_subnet_id" { value = aws_subnet.public_a.id }
output "public_b_subnet_id" { value = aws_subnet.public_b.id }
output "private_a_subnet_id" { value = aws_subnet.private_a.id }
output "private_b_subnet_id" { value = aws_subnet.private_b.id }
output "internet_gateway" { value = aws_internet_gateway.this.id }
output "route_table_public" { value = aws_route_table.public.id }
output "route_table_private" { value = aws_route_table.private.id }

output "public_vm_public_ip" {
  value = aws_instance.public.public_ip
}

output "public_vm_private_ip" {
  value = aws_instance.public.private_ip
}

output "private_vm_private_ip" {
  value = aws_instance.private.private_ip
}
