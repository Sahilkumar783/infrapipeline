rg_name = {
  rg1 = {
    name     = "sahilrg"
    location = "centralindia"
  }
}

vnet_name = {
  vnet1 = {
    name                = "sahilvnet"
    location            = "centralindia"
    resource_group_name = "sahilrg"
    address_space       = ["10.0.0.0/16"]
  }
}

sn_name = {
  sn1 = {
    name                 = "sahilsubnet"
    resource_group_name  = "sahilrg"
    virtual_network_name = "sahilvnet"
    address_prefixes     = ["10.0.1.0/24"]

  }
}

pip_name = {
  pip1 = {
    name                = "sahilpip"
    resource_group_name = "sahilrg"
    location            = "centralindia"
    allocation_method   = "Static"
  }
}

nic_name = {
  nic1 = {
    name                = "sahilnic"
    location            = "centralindia"
    resource_group_name = "sahilrg"
  }
}


vm_name = {
  vm1 = {
    name                = "sahilvm"
    resource_group_name = "sahilrg"
    location            = "centralindia"
    size                = "Standard_D2lds_v6"
  }
}