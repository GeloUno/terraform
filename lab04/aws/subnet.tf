# public subnet

resource "aws_subnet" "public_a" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = "10.10.1.0/24"
  availability_zone = "eu-west-1a"

  map_public_ip_on_launch = true

  tags = {
    Name = "subnet-public-1a-gk-lab-04"
  }
}

resource "aws_subnet" "public_b" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = "10.10.2.0/24"
  availability_zone = "eu-west-1b"

  map_public_ip_on_launch = true

  tags = {
    Name = "subnet-public-1b-gk-lab-04"
  }
}


# private subnet

resource "aws_subnet" "private_a" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = "10.10.3.0/24"
  availability_zone = "eu-west-1a"

  tags = {
    Name = "subnet-private-1a-gk-lab-04"
  }
}

resource "aws_subnet" "private_b" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = "10.10.4.0/24"
  availability_zone = "eu-west-1b"

  tags = {
    Name = "subnet-private-1b-gk-lab-04"
  }
}
