resource "docker_image" "web_server" {
  name = var.image_name
  keep_locally = true
}

resource "docker_container" "web_server" {
  name = var.container_name
  image = docker_image.web_server.image_id

  ports {
    internal = 80
    external = var.port
  }
}