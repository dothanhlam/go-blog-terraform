
data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

resource "aws_eip" "main" {
  instance = aws_instance.web.id
  domain   = "vpc" # Updated from vpc = true which is deprecated

  tags = {
    Name = "${var.project_name}-eip"
  }
}

resource "aws_instance" "web" {
  ami           = data.aws_ami.amazon_linux_2023.id
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.public_1.id # Deploying in one subnet
  
  vpc_security_group_ids = [aws_security_group.ec2.id]

  user_data = templatefile("${path.module}/user_data.sh", {
    app_image   = var.app_image
    db_host     = aws_db_instance.main.address
    db_port     = aws_db_instance.main.port
    db_user     = var.db_username
    db_password = var.db_password
    db_name     = aws_db_instance.main.db_name
    s3_bucket   = aws_s3_bucket.blog_assets.bucket
    s3_region   = var.aws_region
  })

  user_data_replace_on_change = true

  tags = {
    Name = "${var.project_name}-web"
  }
}
