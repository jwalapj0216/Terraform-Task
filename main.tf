provider "aws" {
  region = "ap-south-1"
}

provider "aws" {
  alias  = "us"
  region = "us-east-1"
}


# Dynamic AMI lookup (India)

data "aws_ami" "india_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}


# Dynamic AMI lookup (US)

data "aws_ami" "us_linux" {
  provider    = aws.us
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}


# EC2 India

resource "aws_instance" "india_instance" {
  ami           = data.aws_ami.india_linux.id
  instance_type = "t3.micro"

  tags = {
    Name = "India"
  }
}


# EC2 US

resource "aws_instance" "us_instance" {
  provider      = aws.us
  ami           = data.aws_ami.us_linux.id
  instance_type = "t3.micro"

  tags = {
    Name = "US"
  }
}
