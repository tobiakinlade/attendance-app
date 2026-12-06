module "attendance_app" {
  source = "../../modules/attendance_app"

  aws_region            = var.aws_region
  project_name          = "attendance-app"
  environment           = "staging"
  vpc_cidr              = var.vpc_cidr
  availability_zones    = var.availability_zones
  container_port        = var.container_port
  db_name               = var.db_name
  db_username           = var.db_username
  ecs_task_cpu          = var.ecs_task_cpu
  ecs_task_memory       = var.ecs_task_memory
  desired_count         = var.desired_count
  health_check_path     = var.health_check_path
  domain_name           = var.domain_name
  route53_zone_name     = var.route53_zone_name
  create_route53_record = var.create_route53_record
  alert_email           = var.alert_email
}
