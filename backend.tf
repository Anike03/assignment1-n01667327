terraform {
  backend "azurerm" {
    resource_group_name  = "tfstaten01667327RG"
    storage_account_name = "tfstaten01667327sa"
    container_name       = "tfstatefiles"
    key                  = "assignment1-n01667327.tfstate"
  }
}
