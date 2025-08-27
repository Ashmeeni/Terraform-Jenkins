terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "4.14.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "this" {
  ami            = var.ami
  instance_type  = var.instance_type
  count = 2
  subnet_id      = var.subnet_id
  tags = {
    Name  = "${var.env_name}-ec2-${count.index + 1}"
    Owner = "ProdTeam"
    Env   = var.env_name
  }
}