module "docker" {
  source = "git::ssh://git@github.com/Bysmileth/cloud_lab2.git"

  image           = "nginx:latest"
  memory          = 256
  privileged      = false
  container_count = 3
  container_name  = "web"
  starting_port   = 3000
  internal_port   = 80
}
