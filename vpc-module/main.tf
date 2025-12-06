resource "google_compute_network" "vpc" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "public_subnet" {
  name          = "${var.vpc_name}-public"
  region        = var.region
  network       = google_compute_network.vpc.id
  ip_cidr_range = "10.0.1.0/24"
}

resource "google_compute_subnetwork" "private_subnet" {
  name          = "${var.vpc_name}-private"
  region        = var.region
  network       = google_compute_network.vpc.id
  ip_cidr_range = "10.0.2.0/24"
}
