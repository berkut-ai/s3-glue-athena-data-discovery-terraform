output "s3_bucket_name" {
  value = aws_s3_bucket.data_lake.id
}

output "glue_crawler_name" {
  value = aws_glue_crawler.ml_logs_crawler.name
}

output "athena_workgroup_name" {
  value = aws_athena_workgroup.demo_workgroup.name
}