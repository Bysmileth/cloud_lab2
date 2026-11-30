variable "image" {
  description = "Docker image à utiliser"
  type        = string
  default     = "nginx:latest"
}

variable "memory" {
  description = "Container memory à utiliser"
  type        = number
  default     = 128
}

variable "privileged" {
  description = "Active privileged mode"
  type        = bool
  default     = false
}

variable "container_count" {
  description = "Nombre de container à faire spawn"
  type        = number
  default     = 1
}

variable "container_name" {
  description = "Nom du container"
  type        = string
  default     = "nginx"
}

variable "starting_port" {
  description = "External port"
  type        = number
  default     = 8000
}

variable "internal_port" {
  description = "Internal port"
  type        = number
  default     = 80
}