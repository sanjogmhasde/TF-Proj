# Create the VPC
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  instance_tenancy = "default"
  tags = {
    Name = "MyVPC"
  }
}

# Create an Internet Gateway
resource "aws_internet_gateway" "IGW" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "MyVPC-IGW"
  }
}

# Create Public Subnet in us-east-1a
resource "aws_subnet" "public-1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.0.0/24"
  availability_zone = "us-east-1a"
  map_public_ip_on_launch = true # Instances in public subnet get public IPs
  tags = {
    Name = "MyVPC-Public-1"
  }
}

# Create Public Subnet in us-east-1a
resource "aws_subnet" "public-2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1b"
  map_public_ip_on_launch = true # Instances in public subnet get public IPs
  tags = {
    Name = "MyVPC-Public-2"
  }
}

# Create Private Subnet in us-east-1a
resource "aws_subnet" "private-1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.10.0/24"
  availability_zone = "us-east-1a"
  map_public_ip_on_launch = false
  tags = {
    Name = "MyVPC-Private-1"
  }
}

# Create Private Subnet in us-east-1b
resource "aws_subnet" "private-2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.20.0/24"
  availability_zone = "us-east-1b"
  map_public_ip_on_launch = false
  tags = {
    Name = "MyVPC-Private-2"
  }
}

# Create route table to internet gateway
resource "aws_route_table" "project_rt2" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/24"
    gateway_id = aws_vpc.main.id
  }
    tags = {
    Name = "project-rt"
  }
}

# Associate public subnets with route table
resource "aws_route_table_association" "public_route_1" {
  subnet_id      =  aws_subnet.public-1.id
  route_table_id = aws_route_table.project_rt2.id
}

# Associate public subnets with route table
resource "aws_route_table_association" "public_route_2" {
  subnet_id      = aws_subnet.public-2.id
  route_table_id = aws_route_table.project_rt2.id
}