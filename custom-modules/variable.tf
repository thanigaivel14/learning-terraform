variable "cidr-block" {
  default  = "10.0.0.0/16"
}


variable "public-subnets" {
  type = list(string)
  default = ["10.0.0.0/24"]
}

variable "private-subnets" {
  type = list(string)
  default = ["10.0.1.0/24"]
}