terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.49"
    }
  }
}

# Use the Azure naming module within this module
module "naming" {
  source  = "Azure/naming/azurerm"
  version = ">= 0.4.2"
  prefix  = var.naming_prefix != null ? var.naming_prefix : []
  suffix  = var.naming_suffix != null ? var.naming_suffix : []
}

resource "azurerm_app_configuration" "this" {
  name                = module.naming.app_configuration.name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.sku

  # Disable public network access when using private endpoint
  public_network_access = "Disabled"

  tags = var.tags
}

# Private Endpoint for App Configuration
module "private_endpoint" {
  source = "../private-endpoint"

  naming_prefix                  = var.naming_prefix != null ? [azurerm_app_configuration.this.name] : []
  naming_suffix                  = var.naming_suffix != null ? [azurerm_app_configuration.this.name] : []
  location                       = var.location
  resource_group_name            = var.resource_group_name
  subnet_id                      = var.subnet_id
  private_connection_resource_id = azurerm_app_configuration.this.id
  subresource_names              = ["configurationStores"]
  dns_zone_group_name            = "appconfig-dns-zone-group"
  dns_zone_ids                   = [var.private_dns_zone_id]

  tags = merge(var.tags, {
    environment = var.environment
  })
}
