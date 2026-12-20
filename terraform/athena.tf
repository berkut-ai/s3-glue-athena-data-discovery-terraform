resource "aws_athena_workgroup" "demo_workgroup" {
  name          = "${var.project_prefix}-workgroup"
  force_destroy = true

  configuration {
    enforce_workgroup_configuration = true

    result_configuration {
      output_location = "s3://${aws_s3_bucket.data_lake.id}/athena_results/"
    }
  }
}