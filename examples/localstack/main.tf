terraform {
  required_version = ">= 1.7"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Provider pointed at LocalStack — no real AWS account needed.
provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    ec2 = "http://localhost:4566"
    iam = "http://localhost:4566"
    sts = "http://localhost:4566"
  }
}

module "network" {
  source = "../../modules/network"

  name = "demo"
  public_subnets = {
    a = { cidr = "10.100.1.0/24", az = "us-east-1a" }
    b = { cidr = "10.100.2.0/24", az = "us-east-1b" }
  }
  tags = { project = "infra-modules", managed_by = "terraform" }
}

output "vpc_id" {
  value = module.network.vpc_id
}
