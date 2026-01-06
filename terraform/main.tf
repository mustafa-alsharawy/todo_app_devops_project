terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

# -------- Key Pair --------
resource "aws_key_pair" "todo_key" {
  key_name   = var.key_name
  public_key = file(var.public_key_path)
}

# -------- Security Group --------
resource "aws_security_group" "todo_sg" {
  name        = "todo-app-sg"
  description = "Allow SSH and app port"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Todo App"
    from_port   = 4000
    to_port     = 4000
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

# -------- EC2 Instance --------
resource "aws_instance" "todo_ec2" {
  ami                    = "ami-0a49b025fffbbdac6" # Ubuntu 22.04 (eu-central-1)
  instance_type          = var.instance_type
  key_name               = aws_key_pair.todo_key.key_name
  vpc_security_group_ids = [aws_security_group.todo_sg.id]

  tags = {
    Name = "todo-app-server"
  }
}

