resource "aws_s3_bucket" "my_practice_bucket" {
  bucket = "my-practice-first-bucket"

  tags = {
    Name        = "my-tf-practice-bucket"
  }
}

resource "aws_instance" "my_first_ec2_instance" {
  ami = "ami-0e3c0368ae603fc18"
  instance_type = "t3.micro"

  tags = {
    Name = "TerraWeek-Modified"
  }
}