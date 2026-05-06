data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "ec2_instance" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.nano"
  vpc_security_group_ids = [ aws_security_group.app-sg.id ]
  subnet_id = module.vpc.private_subnets[0]
  associate_public_ip_address = false

  tags = {
    Name = "web-server"
  }
}