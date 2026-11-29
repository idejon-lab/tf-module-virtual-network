output "id" { value = azurerm_virtual_network.this.id }
output "name" { value = azurerm_virtual_network.this.name }
output "subnets" { value = { for k, s in azurerm_subnet.this : k => { id = s.id, name = s.name, address_prefixes = s.address_prefixes } } }
