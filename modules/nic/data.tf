data "azurerm_subnet" "main" {
  for_each = var.nic_name
  name                 = "sahilsubnet"
  virtual_network_name = "sahilvnet"
  resource_group_name  = "sahilrg"
}

data "azurerm_public_ip" "main" {
  for_each = var.nic_name
  name                = "sahilpip"
  resource_group_name = "sahilrg"
}
