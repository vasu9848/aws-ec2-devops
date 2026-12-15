In this first we have to create s3 and Dynamo db table as commented the backend.tf file.
s3 is used to store the state file and Dynamo db table is created to ensure the locking mechanism.
State file can contain the sensitive information and security related so we can't store the state file in Version control systems or in local.
Beacuse of this reason will create an s3 bucket to store the state file and why we need locking mechanism?
For example if two developers are trying to modify the same configuration at a time terraform or provider will confuse because of this reason will create a lock mechasim.
If one person start it a second before the state file will be locked so that other person can have to wait till the first developer completes her/his changes.


main.tf file for executing the modules

provider "aws" {
    region = "ap-southeast-2"
}

module "ec2_creation" {
    source = "./modules/ec2_creation"
    ami_value = "ami-0fb109369e91ab408"
    instance_type_value = "t3.micro"
}
