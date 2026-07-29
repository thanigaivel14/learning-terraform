output "ec2-instance-id" {
  value = aws_instance.web.id
}
output "instance_public_ip" {
  value = aws_instance.web.public_ip
}
output "public_dns" {
  description = "Public DNS of the EC2 instance"
  value       = aws_instance.web.public_dns
}