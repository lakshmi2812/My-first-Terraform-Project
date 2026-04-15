/*
This file has the terraform blocks needed to bring up an Amazon Linux EC2 Instance on AWS.
*/

/****************************************************************************/
/*
The provider block - The Cloud service provider that we have chosen for this project is AWS.
AWS Region is also specified.
*/

provider "aws" {
  region = var.aws_region
}

/****************************************************************************/

/*
The data block - Specifies the name of the ami, and virtualization type(hvm in this example)
*/

data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

/****************************************************************************/

/*
The resource block - Specifies the resource type that we want to spin up - an EC2 instance in this case
The resource type and the name label together form a way to identify the resource
*/

resource "aws_instance" "terraform-first-instance" {
  ami           = data.aws_ami.amazon_linux_2023.id
  instance_type = "t3.micro"

  tags = {
    Name = "My first terraform project"
  }
}




