# Go Blog Terraform Infrastructure

This repository contains Terraform configuration to deploy the `go-blog` application on AWS.

## Infrastructure Architecture

The infrastructure is designed for low cost and testing purposes, deployed in the `ap-southeast-1` region.

-   **Compute**: AWS ECS Cluster with Fargate Spot capacity provider.
-   **Database**: AWS RDS PostgreSQL (`db.t3.micro`, Single-AZ).
-   **Storage**: AWS S3 Bucket for blog assets.
-   **Networking**:
    -   VPC with public subnets (no NAT Gateway to save costs).
    -   Application Load Balancer (ALB) for traffic distribution.
    -   Security Groups for ALB, ECS Tasks, and RDS.
-   **Logging**: CloudWatch Logs with 7-day retention.

## Prerequisites

-   [Terraform](https://www.terraform.io/downloads.html) installed (v1.0+).
-   AWS Credentials configured (e.g., `~/.aws/credentials` or environment variables).

## Usage

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Plan the Deployment

You must provide a database password.

```bash
terraform plan -var="db_password=YOUR_SECURE_PASSWORD"
```

### 3. Apply the Configuration

```bash
terraform apply -var="db_password=YOUR_SECURE_PASSWORD"
```

### 4. Clean Up

To destroy the infrastructure:

```bash
terraform destroy -var="db_password=YOUR_SECURE_PASSWORD"
```

## Variables

| Variable | Description | Default |
| :--- | :--- | :--- |
| `aws_region` | AWS Region to deploy to | `ap-southeast-1` |
| `project_name` | Name of the project | `go-blog` |
| `db_password` | **Required**. Password for the RDS database | - |
| `db_username` | Username for the RDS database | `gobloguser` |
| `app_image` | Docker image for the application | `goblog:latest` |
| `app_port` | Port the application runs on | `8080` |

## Outputs

After a successful apply, Terraform will output:

-   `alb_dns_name`: The URL to access your blog.
-   `rds_endpoint`: The connection endpoint for the database.
-   `s3_bucket_name`: The name of the created S3 bucket.