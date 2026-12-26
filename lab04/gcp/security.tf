resource "google_compute_firewall" "ssh-web" {
  name          = "ssh-web-${local.full_prefix}"
  network       = google_compute_network.this.id
  direction     = "INGRESS"
  priority      = 1000
  source_ranges = [var.admin_ip]
  target_tags   = ["web"]
  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}
resource "google_compute_firewall" "ssh_app" {
  name        = "ssh-app-${local.full_prefix}"
  network     = google_compute_network.this.id
  direction   = "INGRESS"
  priority    = 1000
  source_tags = ["web"]
  target_tags = ["app"]
  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}
