output "aws_security_group" {
  description = "printing out the i of aws security group"
  value       = aws_security_group.web_sg.id

}

output "server_public_ip" {
  description = "value"
  value       = aws_instance.web_server.public_ip
}