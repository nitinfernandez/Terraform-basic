
locals {
  environment = "dev"

  vpc_name = upper(local.environment)
}


module "vpc" {
  source = "./../modules/vpc"

  cidr = "10.0.0.0/16"
}


module "sg" {

  source = "./../modules/sg"

  vpc_id = module.vpc.vpc_id
}



module "alb" {

  source = "./../modules/alb"

  name = "dev-alb"

  vpc_id = module.vpc.vpc_id

  public_subnet_ids = module.vpc.public_subnet_ids

  alb_security_group_id = module.sg.alb_sg_id
}


module "asg" {

  source = "./../modules/asg"

  private_subnet_ids = module.vpc.private_subnet_ids

  security_group_id = module.sg.app_sg_id

  instance_type = "t3.micro"

  desired_capacity = 2

  min_size = 2

  max_size = 4

  target_group_arns = [
    module.alb.target_group_arn
  ]
}
