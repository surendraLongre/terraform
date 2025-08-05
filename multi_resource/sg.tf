resource "aws_security_group" "terra-sg" {
  vpc_id      = aws_vpc.multi_vpc.id
  name        = "unknown-to-me-sg"
  description = "security group for terraform"

  #define outbound rules
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  #define inbound rules
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.var1["my_ip"]]
  }

  tags = {
    Name = "allow-ssh"
  }
}

