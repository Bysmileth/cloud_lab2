variable "image" {
  description = "Docker image à utiliser"
  type        = string
  default     = "nginx:latest"

  validation {
    condition     = length(trimspace(var.image)) > 0
    error_message = "Le nom de l'image ne peut pas être vide."
  }
}

variable "memory" {
  description = "Container memory à utiliser"
  type        = number
  default     = 128

  validation {
    condition     = var.memory >= 10 && floor(var.memory) == var.memory
    error_message = "La mémoire doit être supérieur à 10 MB."
  }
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

  validation {
    condition     = var.container_count >= 1 && floor(var.container_count) == var.container_count
    error_message = "Le nombre de conteneur doit être positive."
  }
}

variable "container_name" {
  description = "Nom du container"
  type        = string
  default     = "nginx"

  validation {
    condition     = can(regex("^[a-zA-Z0-9][a-zA-Z0-9-]*$", var.container_name))
    error_message = "Seulement des lettres et des chiffres."
  }
}

variable "starting_port" {
  description = "External port"
  type        = number
  default     = 8000

  validation {
    condition = (
      var.starting_port >= 1 &&
      var.starting_port <= 65535 &&
      floor(var.starting_port) == var.starting_port
    )
    error_message = "Les ports doivent être entre 1 et 65535."
  }
}

variable "internal_port" {
  description = "Internal port"
  type        = number
  default     = 80

  validation {
    condition = (
      var.internal_port >= 1 &&
      var.internal_port <= 65535 &&
      floor(var.internal_port) == var.internal_port
    )
    error_message = "Les ports doivent être entre 1 and 65535."
  }
}