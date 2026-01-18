output "public_ip" {
  value = aws_instance.public_ec2_instance.public_ip
}

output "private_ip" {
  value = aws_instance.private_ec2_instance.private_ip
}

output "db_endpoint" {
  value = aws_db_instance.db.endpoint
}
output "db_name" {
  value = aws_db_instance.db.db_name
}

