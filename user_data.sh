#!/bin/bash
dnf update -y
dnf install -y docker
systemctl start docker
systemctl enable docker
usermod -a -G docker ec2-user

# Pull the image (assuming public for now, or use ECR credential helper if private)
docker pull ${app_image}

# Run the container
docker run -d \
  -p 80:8080 \
  -e DB_HOST=${db_host} \
  -e DB_PORT=${db_port} \
  -e DB_USER=${db_user} \
  -e DB_PASSWORD=${db_password} \
  -e DB_NAME=${db_name} \
  -e S3_BUCKET=${s3_bucket} \
  -e S3_REGION=${s3_region} \
  --name go-blog \
  --restart always \
  ${app_image}
