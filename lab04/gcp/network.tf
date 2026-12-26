resource "google_compute_network" "this" {
  name                    = "net-${local.full_prefix}"
  auto_create_subnetworks = false

  routing_mode = "REGIONAL"


}
