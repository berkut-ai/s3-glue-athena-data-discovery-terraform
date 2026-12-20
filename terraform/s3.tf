resource "aws_s3_bucket" "data_lake" {
  bucket_prefix = "${var.project_prefix}-"
  force_destroy = true
}

resource "aws_s3_bucket_public_access_block" "data_lake" {
  bucket = aws_s3_bucket.data_lake.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_object" "raw_logs_prefix" {
  bucket = aws_s3_bucket.data_lake.id
  key    = "ml_inference_logs/"
}

resource "aws_s3_object" "athena_results_prefix" {
  bucket = aws_s3_bucket.data_lake.id
  key    = "athena_results/"
}