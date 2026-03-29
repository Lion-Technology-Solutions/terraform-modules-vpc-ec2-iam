terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "vpc" {
  source               = "./vpc"
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  environment          = var.environment
  tags                 = merge(var.tags, { Project = "terraform-modules" })
}

module "iam" {
  source      = "./iam"
  environment = var.environment
  tags        = merge(var.tags, { Project = "terraform-modules" })
}

module "ec2" {
  source               = "./ec2"
  vpc_id               = module.vpc.vpc_id
  public_subnet_id     = element(module.vpc.public_subnet_ids, 0)
  instance_type        = var.instance_type
  key_name             = var.key_name
  allowed_ssh_cidr     = var.allowed_ssh_cidr
  iam_instance_profile = module.iam.instance_profile_name
  ami_id               = var.ami_id
  environment          = var.environment
  tags                 = merge(var.tags, { Project = "terraform-modules" })
}
