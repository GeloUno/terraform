resource "azurerm_resource_group" "this" {
  name     = "rg-${local.lab_prefix}-${local.lab_number}"
  location = "Poland Central"
}
