output "resource_group_id" {
  description = "The full AzureID of the resource group."
  value       = azurerm_resource_group.learn.id
}

output "resource_group_location" {
  value = azurerm_resource_group.learn.location
}