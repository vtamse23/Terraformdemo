resource "aws_instance" "web" {
  ami           = var.os
  instance_type = var.size
 subnet_id = var.subnet
  tags = {
    Name = var.Name
  }
}

variable "os" {
    type = string
    default = "ami-00af95fa354fdb788"
    description = "This is the ami id "
}

variable "size" {
    type = string
    default = "t3.micro"
    description = "This is the instance size "
  
}

variable "Name" {
    type = string
    default = "HelloWneworld"
    description = "This is the Name tag "
  
}

variable "subnet" {
    type = string
    default = "subnet-0f1dcba0b3a5f7399"
    description = "This is the subnet id "
  
}