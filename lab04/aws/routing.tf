resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id


  tags = {
    Name = "rt-public-gk-lab-04"
  }
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.this.id


  tags = {
    Name = "rt-private-gk-lab-04"
  }
}

resource "aws_route" "public_internet_access" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.this.id
}


resource "aws_route_table_association" "public" {
  for_each = {
    "a" = aws_subnet.public_a.id
    "b" = aws_subnet.public_b.id
  }
  subnet_id      = each.value
  route_table_id = aws_route_table.public.id

}

resource "aws_route_table_association" "private" {
  for_each = {
    "a" = aws_subnet.private_a.id
    "b" = aws_subnet.private_b.id
  }

  subnet_id      = each.value
  route_table_id = aws_route_table.private.id
}


resource "aws_route" "private" {
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.this.id
}
