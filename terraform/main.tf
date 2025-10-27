terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = ">= 2.20.0"
    }
  }
}

provider "docker" {
  # Uses local Docker engine via environment; no extra config needed
}

resource "docker_image" "app_image" {
  name = "${var.image_name}:${var.image_tag}"

  build {
    context    = "${path.module}/../app"
    dockerfile = "${path.module}/../app/Dockerfile"
  }
}