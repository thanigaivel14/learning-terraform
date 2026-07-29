resource "aws_vpc" "vpc" {
  cidr_block       = var.cidr-block
  instance_tenancy = "default"

  tags = {
    Name = "${var.name_prefix}-vpc"
  }
}
# internet gate way
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id
  tags = {
    name = "${var.name_prefix}-igw"
  }
}

resource "aws_subnet" "public-sn" {
  count = length(var.public-subnets)
  vpc_id = aws_vpc.vpc.id
  availability_zone   = var.azs[count.index]
  map_public_ip_on_launch = true
  tags ={
      Name = "${var.name_prefix}-public-${var.azs[count.index]}"
      Type = "public"
    }
}

resource "aws_subnet" "private-sn" {
  count = length(var.private-subnets)
  vpc_id = aws_vpc.vpc.id
  availability_zone   = var.azs[count.index]
  tags ={
      Name = "${var.name_prefix}-private-${var.azs[count.index]}"
      Type = "private"
    }
}

//route table creation
resource "aws_route_table" "public-rt" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "public-route"
  }
}

//route table association
resource "aws_route_table_association" "rt-association" {
  count = length(aws_subnet.public-sn)
  subnet_id      = aws_subnet.public-sn[count.index].id
  route_table_id = aws_route_table.public-rt.id
}

//ec2 
resource "aws_instance" "demo1" {
  ami = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"

}