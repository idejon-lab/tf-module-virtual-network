resource "azurerm_virtual_network" "this" {
  name                = var.name
  resource_group_name = var.context.resource_group_name
  location            = var.context.location
  address_space       = var.address_space
  tags                = var.context.tags
}
resource "azurerm_subnet" "this" {
  for_each                          = var.subnets
  name                              = each.value.name
  resource_group_name               = var.context.resource_group_name
  virtual_network_name              = azurerm_virtual_network.this.name
  address_prefixes                  = each.value.address_prefixes
  default_outbound_access_enabled   = false
  private_endpoint_network_policies = each.value.private_endpoint_network_policies
}
