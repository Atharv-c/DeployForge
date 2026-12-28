output "aws_region" {
  description = "AWS region selected for deployment"
  value       = var.aws_region
}

output "ec2_public_ip" {
  description = "Public IP address of the TinyHop EC2 instance"
  value       = aws_instance.tinyhop_server.public_ip
}

output "ec2_public_dns" {
  description = "Public DNS name of the TinyHop EC2 instance"
  value       = aws_instance.tinyhop_server.public_dns
}
