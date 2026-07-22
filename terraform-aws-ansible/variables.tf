variable "aws_region" {
  default = "ap-south-1"
}

variable "instance_type" {
  default = "t3.medium"
}

variable "key_name" {
  description = "Existing AWS Key Pair"
}

variable "allowed_ip" {
  description = "Your public IP"
}
