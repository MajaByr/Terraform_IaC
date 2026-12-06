output "bucket_arns" {
  value = {
    "${var.regions[0]}" = aws_s3_bucket.s3_us_east_1.arn,
    "${var.regions[1]}" = aws_s3_bucket.s3_us_west_2.arn,
  }
}

output "bucket_regions" {
  value = {
    "${aws_s3_bucket.s3_us_east_1.id}" = var.regions[0],
    "${aws_s3_bucket.s3_us_west_2.id}" = var.regions[1],
  }
}

output "bucket_versioning_status" {
  value = {
    "${var.regions[0]}" = aws_s3_bucket_versioning.s3_us_east_1.versioning_configuration[0].status,
    "${var.regions[1]}" = aws_s3_bucket_versioning.s3_us_west_2.versioning_configuration[0].status,
  }
}
