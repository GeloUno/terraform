output "resource_group_name" {
  description = "Name of the Azure Resource Group"
  value       = azurerm_resource_group.this.name
}

output "vnet_address_space" {
  description = "The address space of the VNET"
  value       = azurerm_virtual_network.this.address_space
}

output "vnet_id" {
  description = "The ID of the VNET"
  value       = azurerm_virtual_network.this.id
}

output "web_subnet_id" {
  description = "The ID of the WEB subnet"
  value       = azurerm_subnet.web.id
}

output "app_subnet_id" {
  description = "The ID of the APP subnet"
  value       = azurerm_subnet.app.id
}

output "db_subnet_id" {
  description = "The ID of the DB subnet"
  value       = azurerm_subnet.db.id
}

output "route_table_web_id" {
  description = "The ID of the route table"
  value       = azurerm_route_table.web.id
}
output "route_table_app_id" {
  description = "The ID of the route table"
  value       = azurerm_route_table.app.id
}
output "route_table_db_id" {
  description = "The ID of the route table"
  value       = azurerm_route_table.db.id
}


