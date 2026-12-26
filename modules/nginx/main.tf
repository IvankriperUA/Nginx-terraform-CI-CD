
resource "docker_container" "nginx" {
  name  = var.container_name
  image = data.docker_image.nginx.id

  networks_advanced {
    name = docker_network.app_network.name
  }

  ports {
    internal = 80
    external = var.external_port
  }
}

data "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "docker_network" "app_network" {
  name = terraform.workspace == "default" ? "app_network" : "app_network-${terraform.workspace}"
}
