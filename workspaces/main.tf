provider "aws" {
    region = "ap-southeast-2"
}

variable "ami" {
    description = "The AMI ID to use for the EC2 instance"
}

variable "instance_type" {
    description = "The instance type to use for the EC2 instance"
    type = map(string)

    default = {
        dev = "t3.micro"
        stage = "t3.small"
        prod = "t3.medium"
    }
}

resource "aws_instance" "my_instance" {
    ami = var.ami
    instance_type = lookup(var.instance_type, terraform.workspace, "t3.micro")
}