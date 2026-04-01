output "instance_ip" {
  description = "Public IPv4 address of webserver"
  value       = aws_instance.web.public_ip
}

output "website_url" {
  description = "URL of the deployed website"
  value       = "http://${aws_instance.web.public_ip}:${var.web_port}"
}