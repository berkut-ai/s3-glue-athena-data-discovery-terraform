# AWS Data Lake Schema Evolution & Drift Demo (S3 + Glue + Athena + Terraform)

Infrastructure as Code (Terraform) and sample datasets accompanying the hands-on article **"Data Discovery and Query from S3 using AWS Glue and Amazon Athena"**.

This repository demonstrates how an AWS serverless data lake handles **backward-compatible schema evolution** versus **breaking schema drift** (`HIVE_PARTITION_SCHEMA_MISMATCH`) across partitioned JSON logs.

> 📖 **Full Walkthrough Article:** Read on  
> [AWS Builder Center](#) *(https://builder.aws.com/content/3Nh8iFNirpQj8TJPSJDBmBGVUL0/data-discovery-and-query-from-s3-using-aws-glue-and-amazon-athena)*  
>  [Dev.to](#) *(https://dev.to/dmr4ik/data-discovery-and-query-from-s3-using-aws-glue-and-amazon-athena-2gn9)*

---

## Architecture Overview

1. **Amazon S3 (`s3-query-demo-*`)** — Stores raw partitioned ML inference logs under `ml_inference_logs/` and Athena query outputs under `athena_results/`.
2. **AWS Glue Crawler (`s3-query-demo-crawler`)** — Automatically infers schemas from S3 partitions and updates the Glue Data Catalog.
3. **AWS Glue Data Catalog (`s3-query-demo-db`)** — Stores table definitions and partition metadata.
4. **Amazon Athena (`s3-query-demo-workgroup`)** — Executes serverless SQL queries directly against S3 data.

---

## Repository Structure

```text
.
├── terraform/              # Infrastructure as Code (or place *.tf in root)
│   ├── providers.tf
│   ├── variables.tf
│   ├── s3.tf
│   ├── iam.tf
│   ├── glue.tf
│   ├── athena.tf
│   └── outputs.tf
├── data/                   # Sample JSON datasets simulating 3 days of logs
│   ├── day=16/
│   │   └── logs.json       # Base schema
│   ├── day=17/
│   │   └── logs.json       # Additive & compatible schema change
│   └── day=18/
│       └── logs.json       # Breaking schema change (causes Athena query failure)
├── queries.sql             # Sample Athena SQL queries
├── .gitignore
└── README.md
```
## Prerequisites

* Terraform >= 1.5.0
* AWS CLI configured with valid credentials (aws configure)
* An AWS account with permissions to provision S3, IAM, AWS Glue, and Amazon Athena resources

## Quick Start

```hcl
cd terraform
terraform init
terraform plan # to look what will be created
terraform apply -auto-approve
```
## Clean up

```hcl
terraform destroy -auto-approve
```
