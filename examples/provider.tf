####################################################################################################
#   provider.tf                                                                                    #
####################################################################################################

provider "azurerm" {
  tenant_id                         = var.tenant_id
  resource_providers_to_register    = [
    "Microsoft.Authorization",
    "Microsoft.Network",
  ]
  features {
    enhanced_validation {
      preflight_enabled             = true
      preflight_location_fallback   = "germanywest"
    }
  }
}