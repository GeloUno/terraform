resource "google_compute_router" "this" {
  name    = "router-${local.full_prefix}"
  region  = local.region
  network = google_compute_network.this.id
}
