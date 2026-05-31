# S3 bucket for Terraform remote state

resource "aws_s3_bucket" "remote_s3_bucket" {

  bucket = "josh-batch-10-remote-bucket-001"

  tags = {
    Name = "josh-batch-10-remote-bucket"
  }
}

# DynamoDB table for state locking

resource "aws_dynamodb_table" "basic_dynamodb_table" {

  name         = "josh-batch-10-remote-table-001"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name = "terraform-lock-table"
  }
}