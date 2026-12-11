resource "aws_instance" "public" {
  ami                    = data.aws_ami.ubuntu24.id
  instance_type          = "t3a.micro"
  subnet_id              = aws_subnet.public_a.id
  vpc_security_group_ids = [aws_security_group.public.id]
  key_name               = aws_key_pair.this.key_name

  associate_public_ip_address = true

  credit_specification {
    cpu_credits = "standard"
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 8
    delete_on_termination = true
    encrypted             = true
  }

  tags = {
    Name = "ec2-public-gk-lab-04"
  }
}


resource "aws_instance" "private" {
  ami                    = data.aws_ami.ubuntu24.id
  instance_type          = "t3a.micro"
  subnet_id              = aws_subnet.private_a.id
  vpc_security_group_ids = [aws_security_group.private.id]
  key_name               = aws_key_pair.this.key_name

  associate_public_ip_address = false

  credit_specification {
    cpu_credits = "standard"
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 8
    delete_on_termination = true
    encrypted             = true
  }

  tags = {
    Name = "ec2-private-gk-lab-04"
  }
}
