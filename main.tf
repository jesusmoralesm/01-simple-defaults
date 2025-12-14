terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "5.64.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"
}

resource "aws_instance" "terrafform-ec2" {
  ami               = "ami-00e428798e77d38d9"
  count             = 1
  availability_zone = "us-east-2b"
  instance_type     = "t3.micro"

  tags = {
    env = "demo"
  }
}
