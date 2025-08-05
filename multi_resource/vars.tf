variable "var1" {
  type = map(string)
  default = {
    region    = "us-east-1"
    zone1     = "us-east-1a"
    zone2     = "us-east-1b"
    zone3     = "us-east-1c"
    us-east-1 = "ami-08a6efd148b1f7504"
    sg        = "sg-098077435e8a64392"
    user      = "ec2-user"
    my_ip     = "223.181.75.83/32"
  }
}

