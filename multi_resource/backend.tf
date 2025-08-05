terraform {
  backend "s3" {
    bucket = "mkinko-kubernetes"
    key    = "terraform/backend"
    region = "us-east-1"
  }
}
