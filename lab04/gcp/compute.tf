resource "google_compute_instance" "web" {
  name         = "vm-web-${local.full_prefix}"
  machine_type = "e2-micro"
  zone         = "${local.region}-a"
  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2404-lts-amd64"
      size  = 10
      type  = "pd-standard"
    }
    auto_delete = true
  }

  network_interface {
    subnetwork = google_compute_subnetwork.web.id
    access_config {
    }
  }

  metadata = {
    ssh-keys = "gcpuser:${trimspace(file(pathexpand("~/.ssh/terraform_gcp.pub")))}"
  }

  tags = ["web"]
}
resource "google_compute_instance" "app" {
  name         = "vm-app-${local.full_prefix}"
  machine_type = "e2-micro"
  zone         = "${local.region}-a"
  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2404-lts-amd64"
      size  = 10
      type  = "pd-standard"
    }
    auto_delete = true
  }

  network_interface {
    subnetwork = google_compute_subnetwork.app.id

  }

  metadata = {
    ssh-keys = "gcpuser:${trimspace(file(pathexpand("~/.ssh/terraform_gcp.pub")))}"
  }

  tags = ["app"]
}
