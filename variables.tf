variable "domain_name" {
  description = "The domain name for the Azure B2C tenant."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group in which the Azure AI Foundry instance will be created."
  type        = string
}

variable "display_name" {
  description = "The display name for the Azure B2C tenant."
  type        = string
  default     = ""

}

variable "country_code" {
  description = "The country code for the Azure B2C tenant."
  type        = string
  default     = "CZ"
}

variable "data_residency_location" {
  description = "The data residency location for the Azure B2C tenant."
  type        = string
  default     = "Europe"
}

variable "sku_name" {
  description = "The SKU name for the Azure B2C tenant."
  type        = string
  default     = "PremiumP1"
}

variable "tags" {
  description = "Tags to be applied to the Azure B2C resources."
  type        = map(string)
  default     = {}

}