terraform {
  required_version = ">= 1.5.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "npipe:////./pipe/docker_engine"
}

resource "docker_image" "nginx" {
  name         = var.image_name
  keep_locally = true
}

resource "docker_container" "todo" {
  name  = var.container_name
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = var.external_port
  }

  volumes {
    host_path      = abspath("${path.module}/../index.html")
    container_path = "/usr/share/nginx/html/index.html"
    read_only      = true
  }

  volumes {
    host_path      = abspath("${path.module}/../style.css")
    container_path = "/usr/share/nginx/html/style.css"
    read_only      = true
  }

  volumes {
    host_path      = abspath("${path.module}/../script.js")
    container_path = "/usr/share/nginx/html/script.js"
    read_only      = true
  }

  restart = "unless-stopped"
}
