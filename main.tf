resource "azurerm_resource_group" "trf-rgpn" {
    name = var.rgname
    location = var.location
}
resource "azurerm_virtual_network" "trf-vnet" {
    name                = "trf-vnet"
    address_space       = ["10.0.0.0/16"]
    location            = var.location
    resource_group_name = azurerm_resource_group.trf-rgpn.name
}

resource "azurerm_subnet" "trf-subnet" {
    name                 = "web-subnet"
    resource_group_name  = azurerm_resource_group.trf-rgpn.name
    virtual_network_name = azurerm_virtual_network.trf-vnet.name
    address_prefixes     = ["10.1.0.0/24"]
}