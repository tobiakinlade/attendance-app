output "application_url" {
  value = module.attendance_app.application_url
}

output "alb_dns_name" {
  value = module.attendance_app.alb_dns_name
}

output "ecs_cluster_name" {
  value = module.attendance_app.ecs_cluster_name
}

output "ecs_service_name" {
  value = module.attendance_app.ecs_service_name
}

output "ecr_repository_url" {
  value = module.attendance_app.ecr_repository_url
}
