module "ecr" {
  source = "../../modules/ecr"

  repository_name = var.ecr_repository_name
}

module "ec2" {
  source = "../../modules/ec2"

  name               = var.ec2_name
  instance_type      = var.instance_type
  vpc_id             = var.vpc_id
  subnet_id          = var.subnet_id
  allowed_http_cidrs = var.allowed_http_cidrs
  ecr_repository_arn = module.ecr.repository_arn
}
