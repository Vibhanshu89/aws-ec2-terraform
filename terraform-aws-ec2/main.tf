
# Provider Configuration
provider "aws" {
  region = "ap-south-1" # Mumbai region
}

# EC2 Instance Resource
resource "aws_instance" "my_instance" {
  ami           = "ami-0f58b397bc5c1f2e8" # Amazon Linux 2 AMI (ap-south-1)
  instance_type = "t2.micro"

  tags = {
    Name        = "Terraform-Student-Instance"
    Environment = "Learning"
    ManagedBy   = "Terraform"
  }
}
