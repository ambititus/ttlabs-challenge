

terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "5.80.0"
    }
  }
}

provider "aws" {
 region = "us-east-1"
 default_tags {
   tags = {
     Environment = var.environement
   }
 }
}


locals {
    instance_profile = module.iam.instance_profile
    random_pet = module.random.random_pet 
}


module "ec2" {
  source  = "./modules/ec2/"
instance_profile = local.instance_profile
}


module "iam" {
  source  = "./modules/iam/"
  org-name = "kplabs"
  random_pet = local.random_pet
}

module "random" {
  source  = "./modules/random/"
}


module "s3" {
  source  = "./modules/s3/"
  s3_buckets = ["kplabs-1", "kplabs-2"]
  s3_base_object = "base.txt"
   random_pet = local.random_pet
}


module "sg" {
  source = "./modules/sg"
  sg_name = "kplabs-sg"
}





