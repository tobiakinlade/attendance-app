variable "aws_region" {
  type    = string
  default = "eu-west-2"
}

variable "vpc_cidr" {
  type    = string
  default = "10.20.0.0/16"
}

variable "availability_zones" {
  type    = list(string)
  default = ["eu-west-2a", "eu-west-2b"]
}

variable "container_port" {
  type    = number
  default = 8000
}

variable "db_name" {
  type    = string
  default = "attendancedb"
}

variable "db_username" {
  type    = string
  default = "attendanceadmin"
}

variable "ecs_task_cpu" {
  type    = string
  default = "256"
}

variable "ecs_task_memory" {
  type    = string
  default = "512"
}

variable "desired_count" {
  type    = number
  default = 1
}

variable "health_check_path" {
  type    = string
  default = "/login"
}

variable "domain_name" {
  type    = string
  default = "staging.tech-with-tobi.com"
}

variable "route53_zone_name" {
  type    = string
  default = "tech-with-tobi.com"
}

variable "create_route53_record" {
  type    = bool
  default = true
}

variable "alert_email" {
  type      = string
  sensitive = true
  default   = "tobi.akinlade@outlook.com"
}
