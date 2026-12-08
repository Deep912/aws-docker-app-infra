provider "aws" {
  region = var.aws_region
}

resource "aws_security_group" "web_sg" {
  name        = "allow-web-traffic"
  description = "Allow HTTP inbound traffic"
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]

  }
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["123.201.67.27/32"]
  }

}

resource "aws_instance" "web_server" {
  ami                         = "ami-02fffd5f990bcc920"
  instance_type               = var.instance_type
  vpc_security_group_ids      = [aws_security_group.web_sg.id]
  key_name                    = aws_key_pair.deployer.key_name
  user_data                   = file("${path.module}/scripts/setup.sh")
  user_data_replace_on_change = true
  tags                        = { name = "terraform_web_server" }

}

resource "aws_key_pair" "deployer" {
  public_key = file("${path.module}/aws-lab-key.pub")
}