output "resource_group_name" {
  value = azurerm_resource_group.this.name
}
output "resource_group_id" {
  value = azurerm_resource_group.this.id
}
output "resource_group_location" {
  value = azurerm_resource_group.this.location
}

output "public_web_ip" {
  value = azurerm_public_ip.web.ip_address
}
output "public_app_nat_ip" {
  value = azurerm_public_ip.nat.ip_address
}
output "private_web_ip" {
  value = azurerm_network_interface.web.private_ip_address
}
output "private_app_ip" {
  value = azurerm_network_interface.app.private_ip_address
}

