
locals {
  environment = "dev"

  vpc_name = upper(local.environment)
}


m
module "vpc" {

  source = "../../modules/vpc"

  name = "dev"

  vpc_cidr = "10.0.0.0/16"

  public_subnets = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]

  private_subnets = [
    "10.0.10.0/24",
    "10.0.11.0/24"
  ]
}



module "sg" {

  source = "../../modules/security-group"

  vpc_id = module.vpc.vpc_id
}


module "acm" {

  source = "../../modules/acm"

  domain_name = "fudoshin.com"
}





module "alb" {

  source = "../../modules/alb"

  name = "fudoshin-alb"

  vpc_id = module.vpc.vpc_id

  public_subnet_ids = module.vpc.public_subnet_ids

  alb_security_group_id = module.sg.alb_sg_id

  certificate_arn = module.acm.certificate_arn
}



module "asg" {

  source = "../../modules/asg"

  instance_type = "t3.micro"

  security_group_id = module.sg.app_sg_id

  private_subnet_ids = module.vpc.private_subnet_ids

  target_group_arns = [ module.alb.target_group_arn ]

  desired_capacity = 2

  min_size = 2

  max_size = 4
}
