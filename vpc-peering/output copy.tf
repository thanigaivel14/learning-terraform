output "ec2_instance_id" {
  value = aws_instance.demo-linux["vpc-demo1"].id
}

output "instance_public_ips" {
  value = {
    for k, v in aws_instance.demo-linux :
    k => v.public_ip
  }
}