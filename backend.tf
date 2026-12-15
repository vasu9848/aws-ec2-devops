terraform {
    backend "s3" {
        bucket = "vasu-s3-9848"
        key    = "terraform/Day2_State_file/terraform.tfstate"
        region = "ap-southeast-2"
    }
}