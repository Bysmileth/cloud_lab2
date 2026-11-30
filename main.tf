resource "docker_image" "nginx" {
  name         = var.image
  keep_locally = true
}

resource "docker_container" "nginx" {
  count  = var.container_count
  name   = "${var.container_name}-${count.index + 1}"
  image  = docker_image.nginx.image_id
  memory = var.memory

  privileged = var.privileged

  ports {
    external = var.starting_port + count.index
    internal = var.internal_port
  }
}