output "instance_id" {
  description = "ID of the WordPress EC2 instance"
  value       = aws_instance.wordpress.id
}

output "public_ip" {
  description = "Public IP address of the WordPress server"
  value       = aws_instance.wordpress.public_ip
}

output "website_url" {
  description = "URL of the WordPress website"
  value       = "http://${aws_instance.wordpress.public_ip}"
}