terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
provider "aws" {
  region = "us-east-1"
}

module "aws_vpc" {
  source = "./modules/vpc"
  cidr_block = var.cidr_block
  public-subnet = var.public-subnet
  private-subnet = var.private-subnet
  aws_region = var.aws_region
}
module "secrets" {
  source = "./modules/secrets"
}
module "security_group" {
  source = "./modules/security_groups"
  vpc_id = module.aws_vpc.vpc_id
}

module "database1" {
  source = "./modules/rds"
  db_password = module.secrets.db_password
  db_user = "user1"
  engine_v = "8.0"
  instance_cl = var.db_instance_class
  storage = var.db_allocated_storage
  private_subnet_ids = module.aws_vpc.private_subnet_ids
  db_security_group_id = module.security_group.sg_id_db
}

module "ec2" {
  source = "./modules/ec2"
  public_sn = module.aws_vpc.public_sn
  sg=module.security_group.sg_id_ec2
  db_host = module.database1.db_endpoint
  db_password = module.secrets.db_password
  db_username = "user1"
  db_name = "database1"
}