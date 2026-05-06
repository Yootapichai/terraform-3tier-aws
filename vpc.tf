module "vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name = "my-vpc"
  cidr = "10.0.0.0/16"

  azs              = ["ap-southeast-7a", "ap-southeast-7b"]
  private_subnets  = ["10.0.11.0/24", "10.0.12.0/24", ]
  public_subnets   = ["10.0.101.0/24", "10.0.102.0/24"]
  database_subnets = ["10.0.1.0/24", "10.0.2.0/24"]

  enable_nat_gateway = true
  # ประหยัดเงิน
  single_nat_gateway = true

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}

