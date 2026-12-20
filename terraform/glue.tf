resource "aws_glue_catalog_database" "ml_logs_db" {
  name = "${var.project_prefix}-db"
}

resource "aws_glue_crawler" "ml_logs_crawler" {
  name          = "${var.project_prefix}-crawler"
  database_name = aws_glue_catalog_database.ml_logs_db.name
  role          = aws_iam_role.glue_crawler_role.arn

  s3_target {
    path = "s3://${aws_s3_bucket.data_lake.id}/ml_inference_logs/"
  }

  schema_change_policy {
    delete_behavior = "LOG"
    update_behavior = "UPDATE_IN_DATABASE"
  }
}