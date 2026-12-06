output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.my_ec2.id
}

output "public_ip" {
  description = "EC2 public IP address"
  value       = aws_instance.my_ec2.public_ip
}

output "public_dns" {
  description = "EC2 public DNS"
  value       = aws_instance.my_ec2.public_dns
}

output "security_group_id" {
  description = "Security Group ID"
  value       = aws_security_group.allow_tls.id
}
