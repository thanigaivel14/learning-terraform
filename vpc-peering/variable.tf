variable "vpc-tags" {
    type = map(object({
        Name = string,
        cidr_block = string,
        region= string
    }))

    default = {
      "vpc-demo1" = {
        Name = "Demo-VPC-1",
        cidr_block = "10.1.0.0/16"
        region = "us-east-1"
      },
      "vpc-demo2" = {
        Name = "Demo-VPC-2",
        cidr_block = "10.2.0.0/16"
        region = "us-east-1"
      }
    }
}

