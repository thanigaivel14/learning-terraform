# DB Subnet Group
resource "aws_db_subnet_group" "main" {
  name       = "db-subnet-group"
  subnet_ids = var.private_subnet_ids
}
resource "aws_db_instance" "main" {
  allocated_storage    = var.storage
  db_name              = "database1"
  engine               = "mysql"
  engine_version       = var.engine_v
  instance_class       = var.instance_cl
  username             = var.db_user
  password             = var.db_password
  parameter_group_name = "default.mysql8.0"
  skip_final_snapshot  = true
  vpc_security_group_ids = [var.db_security_group_id]
  db_subnet_group_name   = aws_db_subnet_group.main.name
  publicly_accessible    = false
}