terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

variable "name" { type = string }
variable "subnet_id" { type = string }
variable "zone" { type = string }
variable "ssh_key" { type = string }

data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2404-lts"
}

resource "yandex_compute_instance" "vm" {
  for_each    = toset(["front", "back"])
  name        = "${var.name}-${each.key}"
  zone        = var.zone
  platform_id = "standard-v3"

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      type     = each.key == "front" ? "network-ssd" : "network-hdd"
      size     = each.key == "front" ? 10 : 15
    }
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = each.key == "front"
  }

  metadata = {
    ssh-keys = "ubuntu:${var.ssh_key}"
  }
}

output "addresses" {
  value = {
    for role, vm in yandex_compute_instance.vm : role => {
      private = vm.network_interface[0].ip_address
      public  = role == "front" ? vm.network_interface[0].nat_ip_address : null
    }
  }
}
