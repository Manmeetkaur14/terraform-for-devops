resource "aws_instance" "my_existing_instance" {
    ami           = "ami-07a00cf47dbbc844c"
    instance_type = "t3.micro"
    key_name      = "AWSkey"
}

resource "aws_ec2_instance_state" "my_existing_instance_state" {
    instance_id = aws_instance.my_existing_instance.id
    state       = "running"
}