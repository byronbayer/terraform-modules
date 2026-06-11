output "app_configuration_id" {
  description = "The ID of the App Configuration"
  value       = azurerm_app_configuration.this.id
}

output "app_configuration_name" {
  description = "The name of the App Configuration"
  value       = azurerm_app_configuration.this.name
}

output "app_configuration_endpoint" {
  description = "The endpoint of the App Configuration"
  value       = azurerm_app_configuration.this.endpoint
}

output "private_endpoint_id" {
  description = "ID of the private endpoint"
  value       = module.private_endpoint.id
}

output "private_endpoint_ip" {
  description = "Private IP address of the private endpoint"
  value       = module.private_endpoint.private_ip_address
}
