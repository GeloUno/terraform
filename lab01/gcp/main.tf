resource "google_compute_network" "this" {
  name                    = "gk-lab-01-vpc"
  auto_create_subnetworks = false

  routing_mode = "REGIONAL"
}


resource "google_compute_subnetwork" "web" {
  name                     = "subnet-web"
  ip_cidr_range            = "10.30.1.0/24"
  region                   = "europe-central2"
  network                  = google_compute_network.this.id
  private_ip_google_access = false
}


resource "google_compute_subnetwork" "app" {
  name                     = "subnet-app"
  ip_cidr_range            = "10.30.2.0/24"
  region                   = "europe-central2"
  network                  = google_compute_network.this.id
  private_ip_google_access = false
}


resource "google_compute_subnetwork" "db" {
  name                     = "subnet-db"
  ip_cidr_range            = "10.30.3.0/24"
  region                   = "europe-central2"
  network                  = google_compute_network.this.id
  private_ip_google_access = false
}




