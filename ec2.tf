# Create ec2 instances
resource "aws_instance" "web1" {
  ami           = "ami-0461fa01e655a4ad6"
  instance_type = "t2.micro"
  key_name        = "twotier-key-pair"
  availability_zone = "us-east-1a"
  vpc_security_group_ids      = [aws_security_group.public_sg.id]
  subnet_id                   = aws_subnet.public-1.id
  associate_public_ip_address = true
  tags = {
    Name = "web1_instance"
  }
}

resource "aws_instance" "web2" {
  ami           = "ami-0461fa01e655a4ad6"
  instance_type = "t2.micro"
  key_name        = "twotier-key-pair"
  availability_zone = "us-east-1b"
  vpc_security_group_ids      = [aws_security_group.public_sg.id]
  subnet_id                   = aws_subnet.public-2.id
  associate_public_ip_address = true
  tags = {
    Name = "web2_instance"
  }
}