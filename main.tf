module "vpc" {
  source = "./Modules/VPC"
}

module "ecs" {
  source = "./Modules/ECS"

  vpc_id               = module.vpc.vpc_id
  private_subnet_1     = module.vpc.private_subnet_1
  private_subnet_2     = module.vpc.private_subnet_2
  alb_target_group_arn = module.alb.target_group_arn
}

module "alb" {
  source = "./Modules/ALB"

  vpc_id          = module.vpc.vpc_id
  public_subnet_1 = module.vpc.public_subnet_1
  public_subnet_2 = module.vpc.public_subnet_2
  ecs_sg_id       = module.ecs.ecs_sg_id
}

module "rds" {
  source = "./Modules/RDS"

  vpc_id           = module.vpc.vpc_id
  private_subnet_1 = module.vpc.private_subnet_1
  private_subnet_2 = module.vpc.private_subnet_2
  ecs_sg_id        = module.ecs.ecs_sg_id
}

module "monitoring" {
  source = "./Modules/Monitoring"

  vpc_id = module.vpc.vpc_id
}
