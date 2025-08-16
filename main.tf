data "aws_availability_zones" "available" {
  state = "available"
}

module "vpc" {
  source  = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
}

module "subnet" {
  source              = "./modules/subnet"
  vpc_id              = module.vpc.vpc_id
#   public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  az1                 = data.aws_availability_zones.available.names[0]
  az2                 = data.aws_availability_zones.available.names[1]
  igw_id              = module.vpc.igw_id 
  public_subnet_cidrs = var.public_subnet_cidrs
  azs                = var.azs
}

module "ecr" {
  source              = "./modules/ecr"
  ecr_repo_name       = var.ecr_repo_name
  image_tag_mutability = var.image_tag_mutability
  scan_on_push        = var.scan_on_push

}


module "ecs_alb" {
  source         = "./modules/ecs"
  app_name       = var.app_name
  app_port       = var.app_port
  ecr_image_uri  = var.ecr_image_uri
  vpc_id         = module.vpc.vpc_id
  public_subnets = module.subnet.public_subnet_ids
  
}