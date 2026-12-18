terraform {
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
