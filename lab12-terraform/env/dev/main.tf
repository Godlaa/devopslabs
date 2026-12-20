terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

variable "ssh_key" { type = string }

data "yandex_vpc_subnet" "dev" {
  name = "default-ru-central1-a"
}

module "compute" {
  source    = "../../modules/compute"
  name      = "lab12-dev"
  subnet_id = data.yandex_vpc_subnet.dev.id
  zone      = data.yandex_vpc_subnet.dev.zone
  ssh_key   = var.ssh_key
}

output "addresses" {
  value = module.compute.addresses
}
