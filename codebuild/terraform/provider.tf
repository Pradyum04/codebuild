terraform {
  required_version = ">= 1.3.0"
  backend "s3" {
    bucket       = "terraform-state-bucket"
    key          = "ecs-hello-world/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-south-1"
}
