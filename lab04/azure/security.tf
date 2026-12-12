resource "azurerm_network_security_group" "web" {
  name                = "nsg-web-gk-lab-04"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
}

resource "azurerm_network_security_group" "app" {
  name                = "nsg-app-gk-lab-04"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
}


