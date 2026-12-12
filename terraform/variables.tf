variable "docker_host" {
  description = "Docker daemon endpoint"
  type        = string
  default     = "unix:///var/run/docker.sock"
}

variable "project_name" {
  description = "Infrastructure project name"
  type        = string
  default     = "drupal-ha"
}
