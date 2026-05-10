terraform {
  backend "s3" {
    bucket       = "terraform-state-yootapichai-88902"
    key          = "3-tier/dev/terraform.tfstate"
    region       = "ap-southeast-7"
    encrypt      = true
    use_lockfile = true
  }
}