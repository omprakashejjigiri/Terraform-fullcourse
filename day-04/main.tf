terraform {
      backend "s3" {
    bucket = "ejjigiir-bucket"
    key    = "dev/terraform.tfstate"
    region = "us-east-1"
    use_lockfile = true
    encrypt = true
  }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}

provider "aws" {
  # Configuration options
}



resource "aws_s3_bucket" "my_s3" {
  bucket = "ejjigiri-bucket"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}
