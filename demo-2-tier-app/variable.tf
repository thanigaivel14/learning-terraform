variable "cidr_block" {
  default = "10.0.0.0/16"
}
variable "private-subnet" {
  type = list(string)
  default =  ["10.0.1.0/24","10.0.3.0/24"]
}
variable "public-subnet" {
  type = string
  default = "10.0.2.0/24"

}
variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}
variable "db_allocated_storage" {
  description = "Allocated storage for RDS in GB"
  type        = number
  default     = 10
}
variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}