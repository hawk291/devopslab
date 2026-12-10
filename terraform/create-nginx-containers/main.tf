provider "docker" {}

variable "web_servers" {
  type = map(object({
    port = number
  }))
  default = {
    "web_backend"  = { port = 8001 }
    "web_testing"  = { port = 8002 }
  }
}

resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = false
}

resource "docker_container" "nginx" {
  for_each = var.web_servers

  name  = each.key
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = each.value.port
  }
}