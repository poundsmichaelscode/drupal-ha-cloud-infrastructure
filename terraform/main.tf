locals {
  networks = {
    edge        = false
    application = true
    database    = true
  }
}

module "networking" {
  source   = "./modules/networking"
  for_each = local.networks

  name     = "${var.project_name}-tf-${each.key}"
  internal = each.value
}
