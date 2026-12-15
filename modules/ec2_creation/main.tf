provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_instance" "my_ec2_instance" {
  ami           = var.ami_value
  instance_type = var.instance_type_value

  tags = {
    Name = "My EC2 Instance"
  }
}