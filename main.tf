provider "aws" {
  region = "ap-southeast-2"
}

module "ec2_creation" {
  source = "./modules/ec2_creation"
  ami_value = "ami-0fb109369e91ab408"
  instance_type_value = "t3.micro"
}