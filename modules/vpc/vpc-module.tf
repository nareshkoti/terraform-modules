
resource "aws_vpc" "name" {
  cidr_block = var.vpc_cidr_block
  tags = {
    Name = var.vpc_name
  }
}

resource "aws_subnet" "public_subnet_1" {
  vpc_id = aws_vpc.name.id
  cidr_block = "192.168.0.0/26"
  availability_zone = "us-east-1a"
  tags = {
    Name = "my_vpc_public_subnet_1"
  }
}

resource "aws_subnet" "public_subnet_2" {
  vpc_id = aws_vpc.name.id
  cidr_block = "192.168.0.64/26"
  availability_zone = "us-east-1b"
  tags = {
    Name = "my_vpc_public_subnet_2"
  }
}

resource "aws_subnet" "public_subnet_3" {
  vpc_id = aws_vpc.name.id
  cidr_block = "192.168.0.128/26"
  availability_zone = "us-east-1a"
  tags = {
    Name = "my_vpc_public_subnet_3"
  }
}

resource "aws_subnet" "public_subnet_4" {
  vpc_id = aws_vpc.name.id
  cidr_block = "192.168.0.192/26"
  availability_zone = "us-east-1b"
  tags = {
    Name = "my_vpc_public_subnet_4"
  }
}