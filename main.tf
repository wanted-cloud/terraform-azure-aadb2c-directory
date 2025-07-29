/*
 * # wanted-cloud/terraform-azure-aadb2c-directory
 * 
 * Terraform building block module representing Azure EntraID B2C tenant creation.
 */

resource "azurerm_aadb2c_directory" "this" {
  country_code            = var.country_code
  data_residency_location = var.data_residency_location
  display_name            = var.display_name
  domain_name             = format("%s.onmicrosoft.com", var.domain_name)
  resource_group_name     = var.resource_group_name
  sku_name                = var.sku_name
  tags                    = merge(local.metadata.tags, var.tags)

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_aadb2c_directory"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_aadb2c_directory"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_aadb2c_directory"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_aadb2c_directory"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}