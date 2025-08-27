terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.9.0"
    }
  }

  backend "s3" {
    bucket = "tf-backend123456"
    key    = "terraform/backend/tfstate"
    region = "us-east-1"
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "aws_ec2_instance" {
  count         = 1
  ami           = "ami-020cba7c55df1f615"
  instance_type = "t2.micro"
  tags = {
    Name = "FirstEC2InstanceCreationTerraform"
  }
}

output "ec2_public_ips" {
  value = aws_instance.aws_ec2_instance[*].public_ip
}