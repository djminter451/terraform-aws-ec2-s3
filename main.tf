provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "web" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t2.micro"

  tags = {
    Name = "Dominique-Terraform-EC2"
  }
}

resource "aws_s3_bucket" "bucket" {
  bucket = "djminter-terraform-bucket-2026-001"

  tags = {
    Name = "Dominique-Terraform-Bucket"
  }
}