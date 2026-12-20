variable "ssh_key" { type = string }

module "vpc" {
  source = "../../modules/vpc"
  name   = "lab12-dev"
  cidr   = "10.10.0.0/24"
}

module "compute" {
  source    = "../../modules/compute"
  name      = "lab12-dev"
  subnet_id = module.vpc.subnet_id
  ssh_key   = var.ssh_key
}

output "addresses" {
  value = module.compute.addresses
}
