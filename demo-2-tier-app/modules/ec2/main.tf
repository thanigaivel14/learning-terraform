resource "aws_instance" "web" {
#   ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
    ami = data.aws_ami.ubuntu.id
  instance_type = "t3.small"
  subnet_id     = var.public_sn
  vpc_security_group_ids     = [var.sg]
    key_name = "demo-vpc-1"
    associate_public_ip_address = true
    user_data = templatefile("${path.module}/templates/user_dat.sh", {
    db_host     = var.db_host
    db_username = var.db_username
    db_password = var.db_password
    db_name     = var.db_name
  })
  tags = {
    Name = "demo-instance"
  }
}