output "bucket_name" {
  value = aws_s3_bucket.my_bucket_1.*.id
}
output "bucket_name_second" {
  value = aws_s3_bucket.my_bucket_2.*.id
}
