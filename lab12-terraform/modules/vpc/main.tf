terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

variable "name" { type = string }
variable "cidr" { type = string }

resource "yandex_vpc_network" "network" {
  name = var.name
}

resource "yandex_vpc_subnet" "subnet" {
  name           = var.name
  network_id     = yandex_vpc_network.network.id
  v4_cidr_blocks = [var.cidr]
}

output "subnet_id" {
  value = yandex_vpc_subnet.subnet.id
}
