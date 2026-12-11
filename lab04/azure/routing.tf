resource "azurerm_route_table" "web" {
  name                = "rt-web-gk-lab-04"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
}

resource "azurerm_route_table" "app" {
  name                = "rt-app-gk-lab-04"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
}

resource "azurerm_route_table" "db" {
  name                = "rt-db-gk-lab-04"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name

}


