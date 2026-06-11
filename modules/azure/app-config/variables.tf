variable "naming_prefix" {
  description = "Prefix components for the naming module (e.g., [org, environment, app_name, location])"
  type        = list(string)
  default     = null
}

variable "naming_suffix" {
  description = "Suffix components for the naming module (e.g., [org, environment, app_name, location])"
  type        = list(string)
  default     = null
}

variable "location" {
  description = "The Azure location for the App Configuration"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
}

variable "sku" {
  description = "The SKU name of the App Configuration. Possible values are free and standard"
  type        = string
  default     = "standard"
}

variable "subnet_id" {
  description = "The subnet ID for the private endpoint"
  type        = string
}

variable "private_dns_zone_id" {
  description = "The private DNS zone ID for App Configuration (privatelink.azconfig.io)"
  type        = string
}

variable "environment" {
  description = "The environment name"
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
