resource "aws_security_group" "public" {
  description = "Security group for bastion host"
  vpc_id      = aws_vpc.this.id
  tags = {
    Name = "sg-public-gk-lab-04"
  }
}

resource "aws_security_group" "private" {
  description = "Security group private"
  vpc_id      = aws_vpc.this.id

  tags = {
    Name = "sg-private-gk-lab-04"
  }
}

resource "aws_vpc_security_group_ingress_rule" "public_ssh" {
  security_group_id = aws_security_group.public.id
  description       = "Allow access SSH from administrator"
  cidr_ipv4         = var.admin_ip
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "public_all" {
  security_group_id = aws_security_group.public.id
  description       = "Allow access outbound IPv4 traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_vpc_security_group_ingress_rule" "private_ssh" {
  security_group_id            = aws_security_group.private.id
  referenced_security_group_id = aws_security_group.public.id
  description                  = "Allow SSH from bastion host"
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"

}

resource "aws_vpc_security_group_egress_rule" "private_all" {
  security_group_id = aws_security_group.private.id
  description       = "Allow access outbound IPv4 traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

