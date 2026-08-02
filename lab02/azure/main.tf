resource "azurerm_resource_group" "this" {
  name     = "rg-gk-lab-02"
  location = "Poland Central"
}

resource "azurerm_virtual_network" "this" {
  name                = "vnet-gk-lab-02"
  address_space       = ["10.20.0.0/16"]
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
}

resource "azurerm_subnet" "web" {
  name                 = "subnet-web"
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = ["10.20.1.0/24"]

  default_outbound_access_enabled = false
}

resource "azurerm_subnet" "app" {
  name                 = "subnet-app"
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = ["10.20.2.0/24"]


  default_outbound_access_enabled = false
}

resource "azurerm_subnet" "db" {
  name                 = "subnet-db"
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = ["10.20.3.0/24"]

  default_outbound_access_enabled = false
}

# azure route table 

resource "azurerm_route_table" "web" {
  name                = "rt-gk-lab-02"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
}

resource "azurerm_route" "web_default" {
  name                = "default-deny"
  resource_group_name = azurerm_resource_group.this.name
  route_table_name    = azurerm_route_table.web.name

  address_prefix = "0.0.0.0/0"
  next_hop_type  = "None"
}

resource "azurerm_subnet_route_table_association" "web" {
  subnet_id      = azurerm_subnet.web.id
  route_table_id = azurerm_route_table.web.id
}


