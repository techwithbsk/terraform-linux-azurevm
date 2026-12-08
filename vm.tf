resource "azurerm_linux_virtual_machine" "vm" {
  name                            = var.vmname
  resource_group_name             = azurerm_resource_group.rg.name
  location                        = azurerm_resource_group.rg.location
  size                            = "Standard_D2s_v3"
  admin_username                  = azurerm_key_vault_secret.vm_admin_username.value
  admin_password                  = azurerm_key_vault_secret.vm_admin_password.value
  disable_password_authentication = false

  network_interface_ids = [
    azurerm_network_interface.nic.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  provisioner "local-exec" {
    interpreter = ["PowerShell", "-Command"]
    command     = "echo 'VM Name: ${self.name}', 'Public IP: ${self.public_ip_address}', 'Private IP: ${self.private_ip_address}' > ip_addresses.txt"
  }
}




