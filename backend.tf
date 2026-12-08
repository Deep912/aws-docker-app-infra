terraform {
  backend "s3" {
    bucket       = "deep912-tf-state-lab"
    key          = "aws-docker-app/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
    encrypt      = true
  }
}