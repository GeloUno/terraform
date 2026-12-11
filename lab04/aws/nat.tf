resource "aws_eip" "nat" {
  domain = "vpc"

  tags = {
    Name = "eip-nat-gk-lab-04"
  }
}


resource "aws_nat_gateway" "this" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public_a.id

  connectivity_type = "public"

  depends_on = [aws_internet_gateway.this]

  tags = {
    Name = "nat-gk-lab-04"
  }
}
