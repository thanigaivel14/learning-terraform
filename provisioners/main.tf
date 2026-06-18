resource "aws_security_group" "sg-1" {
  name        = "example-sg"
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

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "demo-1" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
key_name = "demo-vpc-1"
security_groups = [aws_security_group.sg-1.name]
  tags = {
    Name = "first-ec2"
  }
  #for running in the local machine
  # provisioner "local-exec" {
  #   command = "mkdir first-folder"
  # }


  connection {
    type = "ssh"
    user = "ubuntu"
    private_key   = file("demo_linux_key.pem")
    host = aws_instance.demo-1.public_ip  
  }
provisioner "file" {
  source = "demo.sh"
  destination = "/tmp/demo.sh"
}
provisioner "remote-exec" {
  inline = [ 
    "cd /tmp",
    "sh demo.sh"
   ]
}
}