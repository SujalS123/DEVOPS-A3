variable "image_name" {
  description = "Docker image used by the application"
  type        = string
  default     = "nginx:alpine"
}

variable "container_name" {
  description = "Name of the Docker container"
  type        = string
  default     = "todo-terraform-container"
}

variable "external_port" {
  description = "External application port"
  type        = number
  default     = 8086
}
