terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.9.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "dev_ec2" {
  source         = "../modules/ec2-instance"
  ami            = var.ami
  instance_type  = var.instance_type
  count = 2
  env_name = "dev"
  subnet_id      = var.subnet_id
  additional_tags = {
    Owner = "DevTeam"
    Env   = "Dev"
  }
}