provider "aws" {
    region = "us-east-1"
}

resource "aws_vpc" "july17" {
    cidr_block = "10.20.0.0/16"
    tags = {
      Name = "july17_vpc"
    }
}

resource "aws_security_group" "july17_sg" {
     vpc_id = aws_vpc.july17.id
        ingress  {
            from_port = 22
            to_port = 22
            protocol = "tcp"
            cidr_blocks = ["0.0.0.0/0"]
        }
                ingress {
            from_port = 80
            to_port = 80
            protocol = "tcp"
            cidr_blocks =  ["0.0.0.0/0"]
        }
                ingress {
            from_port = 443
            to_port = 443
            protocol = "tcp"
            cidr_blocks = ["0.0.0.0/0"]
        }
                egress {
            from_port = 0
            to_port = 0
            protocol = "-1"
            cidr_blocks =  ["0.0.0.0/0"]
    
        }
        tags ={
        Name ="july17_sg"
            }
}

resource "aws_subnet" "public_subnet" {
    count = 2
    vpc_id = aws_vpc.july17.id
    cidr_block = element( ["10.20.1.0/24", "10.20.2.0/24"],
  count.index)
    availability_zone = "us-east-1${["a","b"][count.index]}"
    map_public_ip_on_launch = true
    tags = {
        Name = "public_subnet_${count.index}"
    }
}
resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.july17.id
    tags = {
        Name = "igw"
    }
}

resource "aws_route_table" "rt" {
    vpc_id = aws_vpc.july17.id
     route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = {
    Name = "rt"
  }
}

resource "aws_route_table_association" "name" {
    count = length(aws_subnet.public_subnet)
    subnet_id = aws_subnet.public_subnet[count.index].id
    route_table_id = aws_route_table.rt.id
}

resource "aws_instance" "Public_instance" {
    count = 2
    ami = "ami-0c55b159cbfafe1f0"
    instance_type = "t2.micro"
    security_groups = [aws_security_group.july17_sg]
    subnet_id = aws_subnet.public_subnet[count.index % length(aws_subnet.public_subnet)].id
     tags = {
    Name = "public_instance_${count.index}"
  }
}