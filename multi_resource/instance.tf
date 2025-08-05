resource "aws_key_pair" "prac-key" {
  key_name   = "prac-key"
  public_key = file("prac-key.pub")
}

resource "aws_instance" "prac-inst" {
  ami                    = var.var1[var.var1["region"]]
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.pub-sub-1.id
  availability_zone      = var.var1["zone1"]
  key_name               = aws_key_pair.prac-key.key_name
  vpc_security_group_ids = [aws_security_group.terra-sg.id]
  tags = {
    Name = "prac-key"
  }
}

resource "aws_ebs_volume" "vol_4_prac" {
  availability_zone = var.var1["zone1"]
  size              = 3
  tags = {
    Name = "extra-vol-4-prac"
  }
}

resource "aws_volume_attachment" "attach_vol_prac" {
  device_name = "/dev/xvdh"
  volume_id   = aws_ebs_volume.vol_4_prac.id
  instance_id = aws_instance.prac-inst.id
}

output "PublicIP" {
  value = aws_instance.prac-inst.public_ip
}
