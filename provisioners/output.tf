output "ec2-instance-id" {
  value = aws_instance.demo-1.id
}
output "instance_public_ip" {
  value = aws_instance.demo-1.public_ip
}