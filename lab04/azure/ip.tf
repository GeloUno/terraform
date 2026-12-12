resource "azurerm_public_ip" "web" {
  name                = "pip-web-${local.full_prefix}"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  allocation_method   = "Static"
  sku                 = "Standard"
  ip_version          = "IPv4"
}


resource "azurerm_public_ip" "nat" {
  name                = "pip-nat-app-${local.full_prefix}"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  allocation_method   = "Static"
  sku                 = "Standard"
  ip_version          = "IPv4"

}
