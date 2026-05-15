terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.1.0"
    }
  }
}

provider "azurerm" {
  subscription_id                 = "7c8730e5-e7a0-457b-b75d-594b088515f3"
  resource_provider_registrations = "none"
  features {}

}