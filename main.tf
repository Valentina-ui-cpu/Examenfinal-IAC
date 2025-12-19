provider "aws" {
  region = var.region
}


# Locals y tags comunes

locals {
  # upper() para demostrar funciones internas:
  common_tags = {
    Environment = upper(var.env)
    Project     = "EXAMEN"
  }
}


# Datos de la AMI Ubuntu

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}


# VPC

module "vpc" {
  source = "./modules/vpc"

  vpc_name        = var.vpc_name
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets

  tags = local.common_tags
}


# Security Groups

module "securitygroups" {
  source = "./modules/securitygroups"

  vpc_id      = module.vpc.vpc_id
  allowed_ips = var.allowed_ips

  
  db_port = lower(var.db_engine) == "postgres" ? 5432 : 3306

  tags = local.common_tags
}


# Backend (EC2 + TargetGroup)

module "backendapp" {
  source = "./modules/backendapp"

  vpc_id             = module.vpc.vpc_id
  private_subnet_ids = module.vpc.private_subnet_ids
  backend_sg_id      = module.securitygroups.backend_sg_id

  ami_id         = data.aws_ami.ubuntu.id
  instance_count = var.instance_count
  env            = var.env

  servers = var.servers

  tags = local.common_tags
}


# Balanceador de carga ALB

module "loadbalancer" {
  source = "./modules/loadbalancer"

  alb_sg_id                = module.securitygroups.alb_sg_id
  public_subnet_ids        = module.vpc.public_subnet_ids
  backend_target_group_arn = module.backendapp.backend_target_group_arn

  tags = local.common_tags
}


# Base de datos RDS

module "database" {
  source = "./modules/database"

  private_subnet_ids = module.vpc.private_subnet_ids
  public_subnet_ids  = module.vpc.public_subnet_ids

  database_sg_id = module.securitygroups.database_sg_id

  db_engine   = var.db_engine
  db_username = var.db_username
  db_password = var.db_password
  db_name     = var.db_name

  tags = local.common_tags
}


# Frontend S3

module "frontend" {
  source = "./modules/frontend"

  count = var.enabled_frontend ? 1 : 0

  bucket_name = "${replace(lower(var.bucket_name), "_", "-")}-${length(var.bucket_name)}"

  tags = local.common_tags
}

