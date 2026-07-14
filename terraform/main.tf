provider "aws" {
  region = var.region
}

resource "aws_instance" "example" {
  ami             = var.ami
  instance_type   = var.instance_type
  key_name        = "Karthik"
  security_groups = ["default"]

  tags = {
    Name        = "Day4-Server"
    Environment = "Dev"
  }
}