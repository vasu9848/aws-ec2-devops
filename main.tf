provider "aws" {
   region = "ap-southeast-2"  
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = "vasu-s3-9848"

  tags = {
    Name        = "My bucket"
  }
}

resource "aws_dynamodb_table" "terraform-lock" {
  name         = "terraform-lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name        = "My table"
  }
}