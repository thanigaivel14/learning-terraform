# EC2 Outputs
output "web_server_public_ip" {
  description = "Public IP address of the web server"
  value       = module.ec2.instance_public_ip
}

output "web_server_public_dns" {
  description = "Public DNS of the web server"
  value       = module.ec2.public_dns
}

output "application_url" {
  description = "URL to access the application"
  value       = "http://${module.ec2.instance_public_ip}"
}


