output "network_names" {
  description = "Provisioned network names"

  value = {
    for key, network in module.networking :
    key => network.name
  }
}

output "network_ids" {
  description = "Provisioned network IDs"

  value = {
    for key, network in module.networking :
    key => network.id
  }
}
