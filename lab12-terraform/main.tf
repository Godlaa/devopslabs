terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

provider "yandex" {
  zone = "ru-central1-d"
}

variable "ssh_key_path" {
  type    = string
  default = "~/.ssh/id_rsa.pub"
}

locals {
  ssh_key = trimspace(file(pathexpand(var.ssh_key_path)))
}

module "dev" {
  source  = "./env/dev"
  ssh_key = local.ssh_key
}

module "prod" {
  source  = "./env/prod"
  ssh_key = local.ssh_key
}

output "addresses" {
  value = {
    dev  = module.dev.addresses
    prod = module.prod.addresses
  }
}
