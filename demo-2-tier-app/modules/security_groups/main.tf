#inbound security group for the ec2 instance
resource "aws_security_group" "ec2-sg" {
  name        = "computer-sg"
  vpc_id      = var.vpc_id
  description = "Allow SSH and HTTP"

   ingress {
    description = "allow MYSQL from EC2"
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    security_groups = [aws_security_group.db-sg.id]
  }
    egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    }

}


#inbound security group for the db instance
resource "aws_security_group" "db-sg" {
  name        = "database-sg"
  vpc_id      = var.vpc_id
  description = "Allow SSH and HTTP"

  ingress {
    description = "allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
   ingress {
    description = "allow SSH"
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