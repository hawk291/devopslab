variable "image_name" {
  description = "The Docker image to use (nginx:latest or httpd:latest)"
  type = string
}

variable "container_name" {
  description = "The name of the container to create"
  type = string
}

variable "port" {
  description = "The host port to map to"
  type = string
}
