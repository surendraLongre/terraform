resource "aws_key_pair" "prac-key" {
	key_name = "prac-key"
	public_key = file("prac-key.pub")
}

resource "aws_instance" "prac-inst" {
	ami = var.var1[var.var1["region"]]
	instance_type = "t2.micro"
	availability_zone = var.var1["zone1"]
	key_name = aws_key_pair.prac-key.key_name
	vpc_security_group_ids = [var.var1["sg"]]
	tags = {
		Name = "prac-key"
	}
	provisioner "file" {
		source = "web.sh"
		destination = "/tmp/web.sh"
	}

	provisioner "remote-exec" {
		inline = [
			"chmod u+x /tmp/web.sh",
			"sudo /tmp/web.sh"
			]
	}

	connection {
		user = var.var1["user"]
		private_key = file("prac-key")
		host = self.public_ip
	}
}
