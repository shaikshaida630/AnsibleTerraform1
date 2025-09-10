provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "example" {
  ami           = "ami-0023921b4fcd5382b"  # Correct and available AMI ID
  instance_type = "t2.micro"
  key_name      = "ansible_key"

  tags = {
    Name = "MyFirstEC2Instance"
  }
}