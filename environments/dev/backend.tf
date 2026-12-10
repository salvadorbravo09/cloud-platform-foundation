terraform {
    required_version = ">= 1.10.0"

    required_providers {
        aws = {
            source  = "hashicorp/aws"
            version = "~> 5.80"
        }
    }

    backend "s3" {
        bucket       = "tfstate-platform-268308030421"
        key          = "dev/terraform.tfstate"
        region       = "us-east-1"
        encrypt      = true
        use_lockfile = true
    }
}

provider "aws" {
    region = "us-east-1"

    default_tags {
        tags = {
        Project     = "cloud-platform-foundation"
        Environment = "dev"
        ManagedBy   = "OpenTofu"
        Owner       = "salvadorbravo09"
        }
    }
}