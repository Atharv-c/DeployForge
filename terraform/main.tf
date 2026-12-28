terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_instance" "tinyhop_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"

  key_name               = aws_key_pair.deployforge.key_name
  vpc_security_group_ids = [aws_security_group.tinyhop_sg.id]

  tags = {
    Name = "DeployForge-TinyHop"
  }
}
