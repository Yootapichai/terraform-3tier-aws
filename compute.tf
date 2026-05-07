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
  count = 2

  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.nano"
  vpc_security_group_ids      = [aws_security_group.app-sg.id]
  subnet_id                   = module.vpc.private_subnets[count.index]
  associate_public_ip_address = false
  
  iam_instance_profile = aws_iam_instance_profile.app_ssm_profile.name

  user_data                   = file("./scripts/user_data.sh")
  user_data_replace_on_change = true

  tags = {
    Name = "web-server-${count.index + 1}"
  }
}