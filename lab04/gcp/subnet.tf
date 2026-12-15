resource "google_compute_subnetwork" "web" {
  name                     = "subnet-web-${local.full_prefix}"
  ip_cidr_range            = "10.30.1.0/24"
  region                   = local.region
  network                  = google_compute_network.this.id
  private_ip_google_access = false
}
resource "google_compute_subnetwork" "app" {
  name                     = "subnet-app-${local.full_prefix}"
  ip_cidr_range            = "10.30.2.0/24"
  region                   = local.region
  network                  = google_compute_network.this.id
  private_ip_google_access = false
}
resource "google_compute_subnetwork" "db" {
  name                     = "subnet-db-${local.full_prefix}"
  ip_cidr_range            = "10.30.3.0/24"
  region                   = local.region
  network                  = google_compute_network.this.id
  private_ip_google_access = false

}
