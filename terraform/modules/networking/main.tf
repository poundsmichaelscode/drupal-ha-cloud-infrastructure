resource "docker_network" "this" {
  name       = var.name
  driver     = "bridge"
  internal   = var.internal
  attachable = true
}
