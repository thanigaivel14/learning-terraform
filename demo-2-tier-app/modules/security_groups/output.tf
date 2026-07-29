output "sg_id_db" {
  value = aws_security_group.db-sg.id
}
output "sg_id_ec2" {
  value = aws_security_group.ec2-sg.id
  
}