output "vpc_id" {
  value       = aws_vpc.main.id
  description = "The ID of the VPC"
}
output "public_sn" {
  value = aws_subnet.public_subnet.id
  description = "The id of the public subnet"
}
output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = [aws_subnet.private_1.id, aws_subnet.private_2.id]
}