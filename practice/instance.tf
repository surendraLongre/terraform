provider "aws" {
	region = var.region
}

resource "aws_instance" "demo2" {
	ami=var.resource["image"]
	instance_type=var.resource["small"]
	availability_zone=var.resource[var.region]
	key_name=var.resource["key"]
	vpc_security_group_ids=[var.resource["sg"]]
	tags={
		Name=var.resource["tag"]
	}
}
