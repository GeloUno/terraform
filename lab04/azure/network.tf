resource "azurerm_virtual_network" "this" {
  name                = "vnet-${local.lab_prefix}-${local.lab_number}"
  address_space       = ["10.20.0.0/16"]
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
}


