terraform {
  required_version = "1.17.3"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
provider "aws" {
  region = "ap-southeast-2"
}

# Create a VPC
resource "aws_vpc" "muthu-task" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "subnet1" {
  vpc_id     = aws_vpc.muthu-task.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "muthu-subnet-1"
  }
}

resource "aws_subnet" "subnet2" {
  vpc_id     = aws_vpc.muthu-task.id
  cidr_block = "10.0.2.0/24"

  tags = {
    Name = "muthu-subnet-2"
  }
}
