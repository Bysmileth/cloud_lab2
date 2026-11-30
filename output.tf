output "container_names" {
  description = "Names of deployed containers"
  value       = docker_container.nginx[*].name
}

output "container_ids" {
  description = "IDs of deployed containers"
  value       = docker_container.nginx[*].id
}

output "container_ports" {
  description = "Mapping between containers and ports"

  value = {
    for index, container in docker_container.nginx :
    container.name => var.starting_port + index
  }
}