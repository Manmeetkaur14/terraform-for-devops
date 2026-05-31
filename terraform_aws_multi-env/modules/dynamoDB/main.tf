
# DynamoDB table for state locking

resource "aws_dynamodb_table" "my_dynamodb_table" {
count = "${var.dynamodb_table_count}"
  name         = "${var.my_dynamoDb_table}-${count.index + 1}"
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


