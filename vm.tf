resource "azurerm_public_ip" "web" {
  name                = "pip-web"
  location            = azurerm_resource_group.learn.location
  resource_group_name = azurerm_resource_group.learn.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_network_interface" "web" {
  name                = "nic-web"
  location            = azurerm_resource_group.learn.location
  resource_group_name = azurerm_resource_group.learn.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.web.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.web.id
  }
}

resource "azurerm_linux_virtual_machine" "web" {
  name                  = "vm-web"
  resource_group_name   = azurerm_resource_group.learn.name
  location              = azurerm_resource_group.learn.location
  size                  = "Standard_D2plds_v6"
  admin_username        = "tridyadmin"
  network_interface_ids = [azurerm_network_interface.web.id]

  admin_ssh_key {
    username   = "tridyadmin"
    public_key = file(pathexpand("~/.ssh/tf_learn_key.pub"))
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server-arm64"
    version   = "latest"
  }
}