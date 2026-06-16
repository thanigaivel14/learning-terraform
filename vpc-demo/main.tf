# This Terraform configuration file defines resources for creating an AWS VPC, an Internet Gateway, and multiple subnets.
#creating awc vpc
resource "aws_vpc" "vpc-1" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = var.vpc-name
  }
}

# creating aws internet gateway and attaching it to the VPC
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.vpc-1.id

  tags = {
    Name = var.igw-name
  }
}

#route table for public subnet
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.vpc-1.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }
}


#creating aws subnets using for_each loop and the subnet-tags variable defined in variable.tf
resource "aws_subnet" "subnets1" {
  for_each = {
    for subnet in var.subnet-tags : subnet.name => subnet
  }
  vpc_id                          = aws_vpc.vpc-1.id
  cidr_block                      = each.value.cidr_block
  availability_zone               = "us-east-1a"  
map_public_ip_on_launch = each.value.public
  tags = {
    Name = each.value.name
  }
}

#creating aws route table association for public subnet
resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.subnets1["public-subnet-1"].id
  route_table_id = aws_route_table.public.id
}


# creating an ec2 instance in the public subnet
resource "aws_instance" "web" {
#   ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
    ami = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.subnets1["public-subnet-1"].id
  security_groups =  [aws_security_group.sg-1.id]
    key_name = "demo-vpc-1"
  tags = {
    Name = "demo-instance"
  }
}

#inbound security group for the ec2 instance
resource "aws_security_group" "sg-1" {
  name        = "example-sg"
  vpc_id      = aws_vpc.vpc-1.id
  description = "Allow SSH and HTTP"

  ingress {
    description = "SSH from IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
    egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    }

}
