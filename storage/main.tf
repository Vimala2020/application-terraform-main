resource "aws_s3_bucket" "b" {
  bucket = "mallayya-demo-bucket"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}