provider "aws" {
  region = var.aws_region
}

#
# Latest Ubuntu 24.04 LTS
#
data "aws_ami" "ubuntu" {
  most_recent = true

  owners = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

#
# VPC
#
resource "aws_default_vpc" "default" {}

resource "aws_default_subnet" "default" {
  availability_zone = "${var.aws_region}a"
}

#
# Security Group
#
resource "aws_security_group" "ansible_sg" {
  name = "ansible-controller-sg"

  ingress {
    description = "SSH"

    from_port = 22
    to_port   = 22

    protocol = "tcp"

    cidr_blocks = [
      var.allowed_ip
    ]
  }

  egress {
    from_port = 0
    to_port   = 0

    protocol = "-1"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  tags = {
    Name = "ansible-controller-sg"
  }
}

#
# EC2 Instance
#
resource "aws_instance" "ansible_controller" {

  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  key_name = var.key_name

  subnet_id = aws_default_subnet.default.id

  vpc_security_group_ids = [
    aws_security_group.ansible_sg.id
  ]

  associate_public_ip_address = true

  user_data = file("${path.module}/scripts/install-ansible.sh")

  root_block_device {
    volume_size = 30
    volume_type = "gp3"
  }

  tags = {
    Name = "Ansible-Control-Node"
    Role = "Automation"
  }
}
