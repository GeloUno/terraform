resource "aws_key_pair" "this" {
  key_name   = "key-gk-lab-04"
  public_key = file(pathexpand("~/.ssh/terraform_aws.pub"))

  tags = {
    Name = "key-gk-lab-04"
  }
}
