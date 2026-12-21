module "vpc_create" {
  source         = "./modules/vpc/"
  vpc_name       = "my-private-vpc"
  vpc_cidr_block = "192.168.0.0/24"
}

terraform {
  backend "s3" {
    bucket = "my-private-files-095866557830-us-east-1-an"
    key = "terraform_state/terraform.tfstate"
    region = "us-east-1"
    use_lockfile = true
  }
}


