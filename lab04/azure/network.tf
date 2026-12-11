resource "azurerm_virtual_network" "this" {
  name                = "vnet-gk-lab-04"
  address_space       = ["10.20.0.0/16"]
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
}

resource "azurerm_subnet" "web" {
  name                 = "subnet-web-gk-lab-04"
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = ["10.20.1.0/24"]

  default_outbound_access_enabled = false
}

resource "azurerm_subnet" "app" {
  name                 = "subnet-app-gk-lab-04"
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = ["10.20.2.0/24"]

  default_outbound_access_enabled = false
}

resource "azurerm_subnet" "db" {
  name                 = "subnet-db-gk-lab-04"
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = ["10.20.3.0/24"]

  default_outbound_access_enabled = false
}
