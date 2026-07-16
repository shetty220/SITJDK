provider "aws" {
    region = var.aws_region
}
resource "aws_vpc" "main" {
    cidr_block = var.cidr_vpc

    tags = {
        Name = "main_vpc"
    }
}
resource "aws_security_group" "vpc_sg" {
    name = "vpc_sg"
    vpc_id = aws_vpc.main.id
    description = "VPC Security Group"

    ingress {
        from_port   = 22  
        to_port     = 22
        protocol    = "TCP"
        cidr_blocks = ["0.0.0.0/0"]
    }
     ingress {
        from_port   = 80  
        to_port     = 80
        protocol    = "TCP"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}



resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.main.id
    cidr_block = var.cidr_subnet

    tags = {
        Name = "public_subnet"
    }
}

  

resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.main.id

    tags = {
        Name = "main_igw"
    }
}
resource "aws_route_table" "public_rt" {
    vpc_id = aws_vpc.main.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw.id
    }
}

resource "aws_route_table_association" "public_rt_assoc" {
    subnet_id      = aws_subnet.public_subnet.id
    route_table_id = aws_route_table.public_rt.id
}
resource "aws_instance" "test" {
    ami           = var.ami
    instance_type = "t2.micro"
    subnet_id     = aws_subnet.public_subnet.id
    security_groups = [aws_security_group.vpc_sg.id]
    key_name = "Karthik" 
    tags = {
        Name = "my_ec2_instance"
    }
}