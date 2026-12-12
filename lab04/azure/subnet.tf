resource "azurerm_subnet" "web" {
  name                 = "subnet-web-${local.lab_prefix}-${local.lab_number}"
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = ["10.20.1.0/24"]

  default_outbound_access_enabled = false
}

resource "azurerm_subnet" "app" {
  name                 = "subnet-app-${local.lab_prefix}-${local.lab_number}"
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = ["10.20.2.0/24"]

  default_outbound_access_enabled = false
}

resource "azurerm_subnet" "db" {
  name                 = "subnet-db-${local.lab_prefix}-${local.lab_number}"
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = ["10.20.3.0/24"]

  default_outbound_access_enabled = false
}
