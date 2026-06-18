variable "cidr-block" {
  type = string
}
variable "name_prefix" {
  default = "vpc-1"
}

variable "public-subnets" {
  type = list(string)
}
variable "azs" {
  type = list(string)
}
variable "private-subnets" {
  type = list(string)
}