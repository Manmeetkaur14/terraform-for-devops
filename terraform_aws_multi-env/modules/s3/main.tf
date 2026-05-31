resource "aws_s3_bucket" "testbucket" {



  bucket = "${var.test_my_app_bucket_d}-${count.index + 1}"

  tags = {
    Name = "${var.test_my_app_bucket_d}-${count.index + 1}"
  }
}