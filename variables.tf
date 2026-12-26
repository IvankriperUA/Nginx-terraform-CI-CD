variable "container_name" {
  description = "Name of the container"
  type        = string
  default     = "nginx"
}

variable "external_port" {
  description = "External port to expose"
  type        = number
  default     = 8080
}


variable "nginx_version" {
  description = "Version of Nginx to use"
  type        = string
  default     = "latest"
}