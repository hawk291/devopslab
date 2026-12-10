provider "docker" {}

module "web_server_1" {
  source         = "./modules/create_any_webserver"
  container_name = "web-server-nginx"
  image_name     = "nginx:latest"
  port           = "8081"
}

module "web_server_2" {
  source         = "./modules/create_any_webserver"
  container_name = "web-server-httpd"
  image_name     = "httpd:latest"
  port           = "8082"
}

output "webserver1_container_id" {
  value = module.web_server_1.container_id
}

output "webserver1_container_name" {
  value = module.web_server_1.container_name
}

output "webserver2_container_id" {
  value = module.web_server_2.container_id
}

output "webserver2_container_name" {
  value = module.web_server_2.container_name
}


