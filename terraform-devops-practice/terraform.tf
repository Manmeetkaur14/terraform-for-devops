terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

    
backend  "s3" {
    bucket = "josh-batch-10-remote-bucket-001"
    dynamodb_table = "josh-batch-10-remote-table-001"
    key = "terraform.tfstate"
    region = "ap-south-1"
} 
} 
