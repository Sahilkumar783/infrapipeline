data "azurerm_network_interface" "main" {
  for_each = var.vm_name
  name                = "sahilnic"
  resource_group_name = "sahilrg"
}