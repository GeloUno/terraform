resource "google_compute_route" "google_dns" {
  name       = "route-google-dns-${local.full_prefix}"
  network    = google_compute_network.this.id
  dest_range = "8.8.8.8/32"
  priority   = 500

  next_hop_gateway = "default-internet-gateway"
}
