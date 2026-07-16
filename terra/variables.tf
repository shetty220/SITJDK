variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  # default     = "us-west-2"
}
variable "cidr_vpc" {
  description = "The CIDR block for the VPC"
  type        = string
  #  default     = "10.0.0.0/16"
}
variable "cidr_subnet" {
  description = "The CIDR block for the subnet"
  type        = string
  # default     = "10.0.1.0/24"
}

variable "ami" {
  description = "The AMI ID to use for the EC2 instance"
  type        = string
  default     = "ami-01edba92f9036f76e" # Example AMI ID, replace with a valid one for your region
}