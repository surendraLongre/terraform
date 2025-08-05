resource "aws_vpc" "multi_vpc" {
  cidr_block           = "10.0.0.0/16"
  instance_tenancy     = "default"
  enable_dns_support   = "true"
  enable_dns_hostnames = "true"
  tags = {
    Name = "vprofile"
  }
}

resource "aws_subnet" "pub-sub-1" {
  vpc_id                  = aws_vpc.multi_vpc.id #get id of the resource after it's created
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = "true"
  availability_zone       = var.var1["zone1"]
  tags = {
    Name = "pub-sub-1"
  }
}

resource "aws_subnet" "pub-sub-2" {
  vpc_id                  = aws_vpc.multi_vpc.id #get id of the resource after it's created
  cidr_block              = "10.0.2.0/24"
  map_public_ip_on_launch = "true"
  availability_zone       = var.var1["zone2"]
  tags = {
    Name = "pub-sub-2"
  }
}

resource "aws_subnet" "pub-sub-3" {
  vpc_id                  = aws_vpc.multi_vpc.id #get id of the resource after it's created
  cidr_block              = "10.0.3.0/24"
  map_public_ip_on_launch = "true"
  availability_zone       = var.var1["zone3"]
  tags = {
    Name = "pub-sub-3"
  }
}

resource "aws_subnet" "pri-sub-1" {
  vpc_id                  = aws_vpc.multi_vpc.id #get id of the resource after it's created
  cidr_block              = "10.0.4.0/24"
  map_public_ip_on_launch = "true"
  availability_zone       = var.var1["zone1"]
  tags = {
    Name = "pri-sub-1"
  }
}

resource "aws_subnet" "pri-sub-2" {
  vpc_id                  = aws_vpc.multi_vpc.id #get id of the resource after it's created
  cidr_block              = "10.0.5.0/24"
  map_public_ip_on_launch = "true"
  availability_zone       = var.var1["zone2"]
  tags = {
    Name = "pri-sub-2"
  }
}

resource "aws_subnet" "pri-sub-3" {
  vpc_id                  = aws_vpc.multi_vpc.id #get id of the resource after it's created
  cidr_block              = "10.0.6.0/24"
  map_public_ip_on_launch = "true"
  availability_zone       = var.var1["zone3"]
  tags = {
    Name = "pri-sub-3"
  }
}

resource "aws_internet_gateway" "manual-IGW" {
  vpc_id = aws_vpc.multi_vpc.id
  tags = {
    Name = "vprofile-IGW"
  }
}

#crete route table to join public subnet with internet gateway

resource "aws_route_table" "pub-route-table" {
  vpc_id = aws_vpc.multi_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.manual-IGW.id
  }

  tags = {
    Name = "pub-route-table"
  }
}

#associate public subnet with the route table

resource "aws_route_table_association" "pub-1-a" {
  subnet_id      = aws_subnet.pub-sub-1.id
  route_table_id = aws_route_table.pub-route-table.id
}

resource "aws_route_table_association" "pub-2-a" {
  subnet_id      = aws_subnet.pub-sub-2.id
  route_table_id = aws_route_table.pub-route-table.id
}

resource "aws_route_table_association" "pub-3-a" {
  subnet_id      = aws_subnet.pub-sub-3.id
  route_table_id = aws_route_table.pub-route-table.id
}

