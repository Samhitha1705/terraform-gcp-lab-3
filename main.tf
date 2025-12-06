# -------------------------------
#   Google Provider Configuration
# -------------------------------

provider "google" {
  credentials = file("C:/Users/1016/OneDrive - Middleware Talents Limited/downloads/terraform-lab3/key.json")
  project     = var.project_id
  region      = var.region
  zone        = var.zone
}

# -------------------------------
#   VPC Module
# -------------------------------

module "vpc" {
  source   = "./vpc-module"
  vpc_name = var.vpc_name
  region   = var.region
}

# -------------------------------
#   PUBLIC VM (with external IP + NGINX)
# -------------------------------

module "public_vm" {
  source           = "./compute-module"
  name             = "public-vm"
  zone             = var.zone
  subnet_id        = module.vpc.public_subnet
  install_script   = "sudo apt update && sudo apt install -y nginx"
  enable_public_ip = true   # << ENABLE external IP
}

# -------------------------------
#   PRIVATE VM (NO external IP)
# -------------------------------

module "private_vm" {
  source           = "./compute-module"
  name             = "private-vm"
  zone             = var.zone
  subnet_id        = module.vpc.private_subnet
  install_script   = "echo 'Private VM Ready' > /tmp/info.txt"
  enable_public_ip = false  # << DISABLE external IP
}
