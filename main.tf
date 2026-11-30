resource "docker_image" "nginx" {
  name         = var.image
  keep_locally = true
}

resource "docker_container" "nginx" {
  count  = var.container_count
  name   = "${var.container_name}-${count.index + 1}"
  hostname = "${var.container_name}-${count.index + 1}"
  image  = docker_image.nginx.image_id
  memory = var.memory

  privileged = var.privileged

  ports {
    external = var.starting_port + count.index
    internal = var.internal_port
  }

  command = [
    "sh",
    "-c",
    "echo \"<h1>Hostname: $(hostname)</h1>\" > /usr/share/nginx/html/index.html && exec nginx -g 'daemon off;'"
  ]
}