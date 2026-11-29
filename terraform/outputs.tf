output "container_name" {
  description = "Provisioned Docker container name"
  value       = docker_container.todo.name
}

output "container_id" {
  description = "Docker container ID"
  value       = docker_container.todo.id
}

output "application_url" {
  description = "URL of the deployed application"
  value       = "http://localhost:${var.external_port}"
}
