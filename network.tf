resource "azurerm_virtual_network" "learn" {
  name                = "vnet-tf-learn"
  address_space       = ["10.50.0.0/16"]
  location            = azurerm_resource_group.learn.location
  resource_group_name = azurerm_resource_group.learn.name
}

resource "azurerm_subnet" "web" {
  name                 = "subnet-web"
  resource_group_name  = azurerm_resource_group.learn.name
  virtual_network_name = azurerm_virtual_network.learn.name
  address_prefixes     = ["10.50.1.0/24"]
}