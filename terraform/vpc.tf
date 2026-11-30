resource "aws_vpc" "main_vpc" {
  tags = {
    name = "Terra-VPC"
  }
  cidr_block           = "10.0.0.0/16"
  instance_tenancy     = "default"
  enable_dns_hostnames = true
}

resource "aws_subnet" "my_subnet" {
  tags = {
    name = "public_subnet"
  }
  cidr_block              = "10.0.1.0/24"
  vpc_id                  = aws_vpc.main_vpc.id
  map_public_ip_on_launch = true
  availability_zone       = "us-east-2a"
}

resource "aws_internet_gateway" "myigw" {
  tags = {
    name = "my-igw"
  }
  vpc_id = aws_vpc.main_vpc.id
}

resource "aws_subnet" "your_subnet" {
  tags = {
    name = "private_subnet"
  }
  vpc_id                  = aws_vpc.main_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-east-2b"
  map_public_ip_on_launch = false

}

resource "aws_route_table" "myrt" {
  vpc_id = aws_vpc.main_vpc.id
  route {
    gateway_id = aws_internet_gateway.myigw.id
    cidr_block = "0.0.0.0/0"
  }
}

resource "aws_route_table_association" "rta" {
  subnet_id      = aws_subnet.my_subnet.id
  route_table_id = aws_route_table.myrt.id
}

