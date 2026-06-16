output "ec2-instance-id" {
  value = aws_instance.web.id
}
output "instance_public_ip" {
  value = aws_instance.web.public_ip
}