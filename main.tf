module "nginx" {
  source = "./modules/nginx"


  container_name = terraform.workspace == "default" ? var.container_name : "${var.container_name}-${terraform.workspace}"
  external_port = terraform.workspace == "staging" ? 9092 : (
    terraform.workspace == "dev" ? 9093 : var.external_port
  )
}