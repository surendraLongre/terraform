variable prov { 
	default = "aws"
}

variable region {
	default="us-east-1"
}

variable resource {
	type = map(string)
	default = {
		name="aws-demo"
		image="ami-08a6efd148b1f7504"
		small="t2.micro"
		large="t3.medium"
		us-east-1="us-east-1a"
		key="jenkins-key"
		sg="sg-098077435e8a64392"
		tag="Name=Dove"
	}
}
