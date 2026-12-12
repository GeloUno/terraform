resource "azurerm_route_table" "web" {
  name                = "rt-web-${local.lab_prefix}-${local.lab_number}"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
}

resource "azurerm_route_table" "app" {
  name                = "rt-app-${local.lab_prefix}-${local.lab_number}"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
}

resource "azurerm_route_table" "db" {
  name                = "rt-db-${local.lab_prefix}-${local.lab_number}"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name

}

resource "azurerm_route" "internet_access" {
  name                = "internet-access"
  resource_group_name = azurerm_resource_group.this.name

  for_each = {
    web = azurerm_route_table.web.name
    app = azurerm_route_table.app.name
  }

  route_table_name = each.value

  address_prefix = "0.0.0.0/0"
  next_hop_type  = "Internet"

}

resource "azurerm_route" "internet_deny" {
  name                = "internet-deny"
  resource_group_name = azurerm_resource_group.this.name
  route_table_name    = azurerm_route_table.db.name

  address_prefix = "0.0.0.0/0"
  next_hop_type  = "None"
}

resource "azurerm_subnet_route_table_association" "web" {
  subnet_id      = azurerm_subnet.web.id
  route_table_id = azurerm_route_table.web.id
}

resource "azurerm_subnet_route_table_association" "app" {
  subnet_id      = azurerm_subnet.app.id
  route_table_id = azurerm_route_table.app.id
}

resource "azurerm_subnet_route_table_association" "db" {
  subnet_id      = azurerm_subnet.db.id
  route_table_id = azurerm_route_table.db.id
}


