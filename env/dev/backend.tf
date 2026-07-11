
terraform {
  backend "s3" {
    bucket = "company-tf-state-dev"
    key    = "networking/terraform.tfstate"
    region = "eu-west-1"

    use_lockfile = true
  }
}
