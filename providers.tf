terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.7.0"
    }
  }

  backend "s3" {
    bucket = "terraform-state"
    key    = "terraform-docker/terraform.tfstate"
    region = "us-east-1"

    endpoints = {
      s3 = "http://localhost:8333"
    }

    use_path_style              = true
    use_lockfile                = true
    skip_credentials_validation = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    skip_metadata_api_check     = true
    skip_s3_checksum            = true
    encrypt                     = false
  }
}

provider "docker" {}