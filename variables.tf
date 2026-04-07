variable "aws_region" {
  description = "AWS region"
  default     = "us-east-1"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "instance_type_web" {
  default = "t3.micro"
}

variable "instance_type_db" {
  default = "t3.small"
}

variable "my_ip" {
  description = "Your public IP for SSH access (e.g. 1.2.3.4/32)"
}

variable "ssh_user" {
  default = "ec2-user"
}

variable "key_name" {
    description = "The name of the existing AWS key pair"
    default = "terrra-key"
}

variable "ssh_password" {
  description = "Password for SSH access (as per requirements)"
  sensitive   = true
}

