# private scope with doesnt change in runtime 

locals {
  ec2_key_name = "terrform_automate_key.pub"
}



# key

resource "aws_key_pair"  "my_key_pair" {

     key_name = local.ec2_key_name
     public_key = file("terrform_automate_key.pub")


}


# VPC


resource "aws_default_vpc" "default" {

}



# security group


resource "aws_security_group" "my_security_group" {

    name= "t-security-group"
    description = "Allow TLS inbound traffic and all outbound traffic"
    vpc_id = aws_default_vpc.default.id

}

# inbound traffic

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.my_security_group.id
  cidr_ipv4         = aws_default_vpc.default.cidr_block
  from_port         = "80"
  ip_protocol       = "tcp"
  to_port           = "80"

}



resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.my_security_group.id
  cidr_ipv4         = aws_default_vpc.default.cidr_block
  from_port         = "22"
  ip_protocol       = "tcp"
  to_port           = "22"

}



# outbound traffic


resource "aws_vpc_security_group_egress_rule" "allow_all" {
  security_group_id = aws_security_group.my_security_group.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports

}


# aws instance


resource "aws_instance" "my_instance" {

    ami = "ami-09ed39e30153c3bf9"   # Os AMI ID
    instance_type = "t3.small"    # Instance type
    key_name  = aws_key_pair.my_key_pair.key_name   # Instance key
    vpc_security_group_ids = [ aws_security_group.my_security_group.id ]  # VPC and Security group

    # root storage (EBS)
    root_block_device {

       volume_size = var.ec2_instance_volume
       volume_type = "gp3"

}

   tags = {

       Name = var.ec2_instance_name   # Instance Name

     }

}

resource "aws_ec2_instance_state" "my_instance_state" {

  instance_id = aws_instance.my_instance.id
  state = var.aws_ec2_instance_state
}