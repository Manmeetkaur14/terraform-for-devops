variable "ec2_instance_name" {

    description = "This varaible holds ec2 instance name"
    default = "terra-auto-server"
    type = string
  
}


variable "ec2_instance_aim_id" {

    description = "This varaible holds ec2 AMI ID of instance"
    default = "ami-09ed39e30153c3bf9"
    type = string
  
}

variable "ec2_instance_type" {

    description = "This varaible holds ec2 instance Type"
    default = "t3.micro"
    type = string
  
}




variable "ec2_instance_count" {

    description = "This varaible holds ec2 intance count"
    type = number
  
}


variable "aws_ec2_instance_state" {

    description = "This varaible holds ec2 instance volume"
    default = "running"
    type = string
  
}

variable "env" {
  description = "Environment name"
  type        = string
}

variable "ec2_instance_volume" {
  default = 10
  type = number
}