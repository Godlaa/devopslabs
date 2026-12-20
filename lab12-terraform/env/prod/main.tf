variable "ssh_key" { type = string }

module "vpc" {
  source = "../../modules/vpc"
  name   = "lab12-prod"
  cidr   = "10.20.0.0/24"
  zone   = "ru-central1-d"
}

module "compute" {
  source    = "../../modules/compute"
  name      = "lab12-prod"
  subnet_id = module.vpc.subnet_id
  zone      = module.vpc.zone
  ssh_key   = var.ssh_key
}

output "addresses" {
  value = module.compute.addresses
}
