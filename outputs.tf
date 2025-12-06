output "ec2_public_ip" {
  description = "The public IP of the web server"
  value       = aws_eip.main.public_ip
}

output "rds_endpoint" {
  description = "The endpoint of the RDS database"
  value       = aws_db_instance.main.endpoint
}

output "s3_bucket_name" {
  description = "The name of the S3 bucket"
  value       = aws_s3_bucket.blog_assets.bucket
}

output "ec2_instance_id" {
  description = "The ID of the web server instance"
  value       = aws_instance.web.id
}

output "rds_instance_identifier" {
  description = "The identifier of the RDS database"
  value       = aws_db_instance.main.id
}
