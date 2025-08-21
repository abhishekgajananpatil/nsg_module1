
resource "azurerm_resource_group" "sg1" {

  name     = var.resource_group_name
  location = var.resource_group_location
}

resource "azurerm_network_security_group" "nsg" {
  name                = "${var.resource_group_name}-nsg"
  location            = azurerm_resource_group.sg1.location
  resource_group_name = azurerm_resource_group.sg1.name


   dynamic "security_rule" {
  for_each = { for port in var.inbound_ports : port => port }

  content {
    name                       = "Inbound-${security_rule.key}"
    description                = "Allow inbound traffic on port ${security_rule.value}"
    priority                   = 100 + index(var.inbound_ports, security_rule.value)
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = security_rule.value
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}
}