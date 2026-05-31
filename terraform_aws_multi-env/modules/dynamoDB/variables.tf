    variable "my_dynamoDb_table" {

        description = "This varaible holds dynamobd_table"
        default = "josh-batch-10-my-table-001"
        type = string
    
    }

    variable "env" {
    description = "Environment name" # this var holds the enivorment
    type        = string
    }


    variable "dynamobd_table_count" {
        description = "This var holds dynamodb_table_count"
        type = number
    }

