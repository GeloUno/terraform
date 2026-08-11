output "vpc_id" {
  description = "The ID of the VPC"
  value       = google_compute_network.this.id
}

output "vpc_name" {
  description = "The name of the VPC"
  value       = google_compute_network.this.name
}

output "web_subnet_id" {
  description = "The ID of the WEB subnet"
  value       = google_compute_subnetwork.web.id
}

output "app_subnet_id" {
  description = "The ID of the APP subnet"
  value       = google_compute_subnetwork.app.id
}

output "db_subnet_id" {
  description = "The ID of the DB subnet"
  value       = google_compute_subnetwork.db.id
}


