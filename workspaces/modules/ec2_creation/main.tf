provider "aws" {
    region = "ap-southeast-2"
}

variable "ami" {
    description = "The AMI ID to use for the EC2 instance"
}

variable "instance_type" {
    description = "The instance type to use for the EC2 instance"
}

resource "aws_instance" "my_instance" {
    ami = var.ami
    instance_type = var.instance_type
}