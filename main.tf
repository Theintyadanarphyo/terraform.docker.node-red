
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///Users/miller/.docker/run/docker.sock"
}

# Download Node-RED Image
resource "docker_image" "apple" {
  name         = "nodered/node-red:latest"
  keep_locally = true
}

# Create Node-RED Container
resource "docker_container" "apple" {
  name  = "my-apple"
  image = docker_image.apple.image_id

  ports {
    internal = 1880
    external = 1880
  }

  restart = "unless-stopped"
}

# Display Container ID
output "apple_container_id" {
  value = docker_container.apple.id
}

# Display Container Name
output "apple_container_name" {
  value = docker_container.apple.name
}

