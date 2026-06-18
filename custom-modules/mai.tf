
data "aws_availability_zones" "available" {
  state = "available"
}
data "aws_caller_identity" "current" {}
module "vpc" {
  source          = "./modules/vpc"
  azs             = slice(data.aws_availability_zones.available.names, 0, 2)
  private-subnets = var.private-subnets
  public-subnets  = var.public-subnets
  cidr-block      = var.cidr-block
}
