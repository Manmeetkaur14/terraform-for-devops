variable "ec2_instance_name" {

    description = "This varaible holds ec2 instance name"
    default = "terra-auto-server"
    type = string
  
}

variable "ec2_instance_volume" {

    description = "This varaible holds ec2 instance volume"
    default = "10"
    type = number
  
}


variable "aws_ec2_instance_state" {

    description = "This varaible holds ec2 instance volume"
    default = "running"
    type = string
  
}
