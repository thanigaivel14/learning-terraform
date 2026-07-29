variable "cidr_block" {
  type = string
}

variable "public-subnet" {
  type = string
}
variable "private-subnet" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
  # default     = ["10.0.2.0/24", "10.0.3.0/24"]
}
variable "aws_region" {
  description = "AWS Region"
  type        = string
}