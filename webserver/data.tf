terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 3.0"
    }
  }
}

# Configure the AWS Provider

provider "aws" {
  region = "us-east-1"
  access_key = var.aws_access_key
  secret_key = var.aws_secret_key
}

data "aws_ami" "app" {
  most_recent      = true
  owners           = ["self"]
  filter {
    name   = "name"
    values = ["app-ami*"]
  }
}

data "template_file" "userdata" {
  template = "${file("userdata.tpl")}"

  vars = {
    rds_db_username      = var.rds_db_username
    rds_db_userpwd       = var.rds_db_userpwd
   #gitlab_username      = var.gitlab_username
	gitlab_access_token  = var.gitlab_access_token
	bucket_name          = var.bucket_name
	rds_endpoint         = data.aws_db_instance.database.endpoint
	
  }
}

data "aws_db_instance" "database" {
  db_instance_identifier = "bits-proj-rds"
}


#output
output "ip" {
  value = "${aws_instance.this.public_ip}"
}
