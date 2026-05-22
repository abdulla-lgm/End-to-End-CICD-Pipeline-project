provider "aws" {
  region = "us-east-1" 
}

# Create a Security Group to allow Web and SSH traffic
resource "aws_security_group" "pipeline_sg" {
  name        = "pipeline-security-group"
  description = "Allow SSH and HTTP traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # For production, restrict this to your IP
  }

  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Provision the EC2 Instance
resource "aws_instance" "devops_server" {
  ami           = "ami-080e1f13689e07408" # Ubuntu 22.04 LTS AMI in us-east-1
  instance_type = "t2.micro"
  key_name      = "your-aws-key-pair" # Replace with your actual AWS key pair name

  vpc_security_group_ids = [aws_security_group.pipeline_sg.id]

  tags = {
    Name = "DevOps-Pipeline-Host"
  }
}

output "instance_public_ip" {
  value = aws_instance.devops_server.public_ip
}