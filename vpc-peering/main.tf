#creaing vpcs
resource "aws_vpc" "vpc-peering-demo" {
    for_each = var.vpc-tags
  cidr_block       = each.value.cidr_block
  instance_tenancy = "default"
  tags = {
    Name = each.value.Name
  }
}
#creating subnets and associating with vpcs
resource "aws_subnet" "subnet-demo" {
     for_each = {
    "vpc-demo1" = "10.1.1.0/24"
    "vpc-demo2" = "10.2.1.0/24"
  }
  vpc_id     = aws_vpc.vpc-peering-demo[each.key].id
  cidr_block = each.value
  map_public_ip_on_launch = true
  availability_zone = "us-east-1a"
  tags = {
    Name = "sn-${each.key}"
  }
}
resource "aws_route_table_association" "public" {

  for_each = aws_subnet.subnet-demo

  subnet_id      = each.value.id
  route_table_id = aws_route_table.public[each.key].id
}

#creating internet gateway
resource "aws_internet_gateway" "igw" {
    for_each = aws_vpc.vpc-peering-demo
  vpc_id = each.value.id    
  
  tags = {
    Name = "igw-${each.key}"
  }
}
 


#creating security group
locals {
  peer_cidr = {
    "vpc-demo1" = aws_vpc.vpc-peering-demo["vpc-demo2"].cidr_block
    "vpc-demo2" = aws_vpc.vpc-peering-demo["vpc-demo1"].cidr_block
  }
}

resource "aws_security_group" "sg" {
  for_each    = aws_vpc.vpc-peering-demo
  name        = "demo-sg-${each.key}"
  vpc_id      = aws_vpc.vpc-peering-demo[each.key].id
  description = "Allow SSH and HTTP"

  ingress {
    description = "SSH from IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "ICMP from peer VPC"
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = [local.peer_cidr[each.key]]
  }

  ingress {
    description = "All TCP from peer VPC"
    from_port   = 0
    to_port     = 65535
    protocol    = "tcp"
    cidr_blocks = [local.peer_cidr[each.key]]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
#creating vpc-peering connection
resource "aws_vpc_peering_connection" "peering-to-dmo2" {
  vpc_id = aws_vpc.vpc-peering-demo["vpc-demo1"].id
    peer_vpc_id = aws_vpc.vpc-peering-demo["vpc-demo2"].id
    auto_accept = false
    tags ={
        name = "peering-demo1-to-demo2" 
        side = "requester"
    }
}
resource "aws_vpc_peering_connection_accepter" "accept-demo1" {
  provider = aws.primary
    vpc_peering_connection_id = aws_vpc_peering_connection.peering-to-dmo2.id

    auto_accept = true
}
resource "aws_route_table" "public" {
  for_each = aws_vpc.vpc-peering-demo
  vpc_id   = each.value.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw[each.key].id
  }

  route {
    cidr_block                = each.key == "vpc-demo1" ? aws_vpc.vpc-peering-demo["vpc-demo2"].cidr_block : aws_vpc.vpc-peering-demo["vpc-demo1"].cidr_block
    vpc_peering_connection_id = aws_vpc_peering_connection.peering-to-dmo2.id
  }
}

#creating and launching ec2 instance
resource "aws_instance" "demo-linux" {
    for_each = aws_vpc.vpc-peering-demo
    ami = data.aws_ami.ubuntu.id
    instance_type = "t3.micro"
    subnet_id = aws_subnet.subnet-demo[each.key].id
    vpc_security_group_ids= [aws_security_group.sg[each.key].id]
    key_name = "demo-vpc-1"
    tags = {
        Name = "demo-linux-${each.key}" }

}
