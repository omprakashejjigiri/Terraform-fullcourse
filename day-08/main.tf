resource "aws_s3_bucket" "my_bucket_1" {
  count = length(var.bucket_name)
  bucket = var.bucket_name[count.index]
  tags = var.tags
}

resource "aws_s3_bucket" "my_bucket_2" {
  count = length(var.bucket_name)
  bucket = "${var.bucket_name[count.index]}-second"
  depends_on = [aws_s3_bucket.my_bucket_1]
  tags = var.tags
}

