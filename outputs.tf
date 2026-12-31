output "resource_group_id" {
  description = "The full AzureID of the resource group."
  value       = azurerm_resource_group.learn.id
}

output "resource_group_location" {
  value = azurerm_resource_group.learn.location
}

output "vm_public_ip" {
  description = "The public IP address of the web VM."
  value       = azurerm_public_ip.web.ip_address
}