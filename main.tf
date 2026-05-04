#Region y proveedor
provider "aws" {
    region = "us-east-1"
}

#Crear VPC
resource "aws_vpc" "mi_vpc" {
  cidr_block = "10.9.0.0/16"

  tags = {
    Name = "tf-mi_vpc"
  }
}

resource "aws_subnet" "mi_subnet" {
  vpc_id     = aws_vpc.mi_vpc.id
  cidr_block = "10.9.3.0/24"

  tags = {
    Name = "tf-mi_subnet"
  }
}

resource "aws_security_group" "gs_migrupo" {
  name = "mi_gs"
  vpc_id = aws_vpc.mi_vpc.id

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    description = "Acceso al puerto 80 desde el exterior"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
  }
}

#Crear EC2
resource "aws_instance" "mi_ec2" {
  ami           = "ami-0ed094fb1304fd857"
  instance_type = "t3.micro"
  key_name      = "vockey"
  subnet_id     = aws_subnet.mi_subnet.id
  vpc_security_group_ids = [aws_security_group.gs_migrupo.id]

  tags = {
    Name = "EC2Instance"
  }
}