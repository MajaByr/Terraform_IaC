# uses default provider configuration
resource "aws_s3_bucket" "my_bucket" {
  bucket = "mlops-bucket-2026-12-06-10238573208156"
  tags = {
    Name = "my-bucket"
  }
}

# alias provider specified, it will use its configuration
resource "aws_s3_bucket" "my_bucket_us_west_2" {
  bucket   = "mlops-bucket-2026-12-06-10238573208157"
  provider = aws.us_west_2
  tags = {
    Name = "my-bucket"
  }
}