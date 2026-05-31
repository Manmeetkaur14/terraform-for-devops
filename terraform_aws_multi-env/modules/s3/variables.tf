variable "test_my_app_bucket_d" {
  type = string
}



variable "env" {
  description = "Environment name"
  type        = string
}


variable "s3_bucket_count" {
        description = "This var holds dynamodb_table_count"
        type = number
    }

