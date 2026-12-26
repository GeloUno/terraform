output "web_priv_ip" {
  value = google_compute_instance.web.network_interface[0].network_ip
}

output "web_public_ip" {
  value = google_compute_instance.web.network_interface[0].access_config[0].nat_ip
}

output "app_priv_ip" {
  value = google_compute_instance.app.network_interface[0].network_ip
}

output "vpc_id" {
  value = google_compute_network.this.id
}
