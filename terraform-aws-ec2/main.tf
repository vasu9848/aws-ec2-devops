provider "aws" {
  region = "ap-south-2"
}

terraform {
  backend "s3" {
    bucket       = "terraform-remote-state-vasu"
    key          = "terraform.tfstate"
    region       = "ap-south-2"
    use_lockfile = true
  }
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

resource "aws_instance" "test_instance" {
  ami           = var.ami_id
  instance_type = "t3.micro"
}

