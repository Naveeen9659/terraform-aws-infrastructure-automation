terraform {
  backend "s3" {
    bucket       = "project03-terraform-state-716b33b2"
    key          = "project03/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
