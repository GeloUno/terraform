resource "azurerm_resource_group" "this" {
  name     = "rg-${local.full_prefix}"
  location = "Poland Central"
}
