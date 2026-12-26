resource "google_compute_router_nat" "router_nat" {
  name                               = "router-nat-${local.full_prefix}"
  router                             = google_compute_router.this.name
  region                             = local.region
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"
  nat_ip_allocate_option             = "AUTO_ONLY"
  subnetwork {
    name                    = google_compute_subnetwork.app.id
    source_ip_ranges_to_nat = ["PRIMARY_IP_RANGE"]
  }
}
