variable "vpc-name" {
  default = "vpc-demo"
}

variable "igw-name" {
  default = "igw-demo"
}

variable "subnet-tags" {
  type = list(object({
    cidr_block = string,
    name       = string ,
    public     = bool   
  }))

  default = [ {
    cidr_block = "10.0.1.0/24",
    name = "public-subnet-1",
    public = true
  },{
    cidr_block = "10.0.2.0/24",
    name = "private-subnet-1",
    public = false
  } ]

}
