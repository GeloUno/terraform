resource "azurerm_resource_group" "this" {
  name     = "rg-${local.name_prefix}"
  location = "Poland Central"
}
