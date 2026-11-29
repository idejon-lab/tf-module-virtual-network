resource "azurerm_resource_group" "example" {
  name     = "rg-${var.name}"
  location = var.location
}
locals {
  context = {
    resource_group_name = azurerm_resource_group.example.name
    location            = azurerm_resource_group.example.location
    tags                = { environment = "dev", managed_by = "terraform", repo = "tf-module-virtual-network" }
  }
}
module "example" {
  source        = "../"
  name          = var.name
  context       = local.context
  address_space = ["10.240.0.0/16"]
  subnets = {
    workload  = { name = "snet-workload", address_prefixes = ["10.240.1.0/24"] }
    endpoints = { name = "snet-endpoints", address_prefixes = ["10.240.2.0/24"], private_endpoint_network_policies = "Enabled" }
  }
}
