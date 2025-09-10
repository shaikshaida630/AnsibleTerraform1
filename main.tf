provider "aws" {
  region = "us-east-1"  # Aap apni region set kar sakte ho
}

resource "aws_instance" "example" {
  ami           = "ami-0c55b159cbfafe1f0"  # Amazon Linux 2 AMI, region ke hisaab se change ho sakta hai
  instance_type = "t2.micro"

  # SSH ke liye key name dalenge (jo AWS console mein pehle create karte hain)
  key_name = "your-key-name"

  tags = {
    Name = "MyFirstEC2Instance"
  }
}