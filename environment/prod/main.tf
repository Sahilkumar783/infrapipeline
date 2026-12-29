module "rg" {
  source  = "../../modules/rg"
  rg_name = var.rg_name
}

module "vnet" {
  source     = "../../modules/vnet"
  vnet_name  = var.vnet_name
  depends_on = [module.rg]
}

module "sn" {
  source     = "../../modules/subnet"
  sn_name    = var.sn_name
  depends_on = [module.vnet]
}

module "pip" {
  source     = "../../modules/pip"
  pip_name   = var.pip_name
  depends_on = [module.sn]
}

module "nic" {
  source     = "../../modules/nic"
  nic_name   = var.nic_name
  depends_on = [module.pip]
}

module "vm" {
  source     = "../../modules/vm"
  vm_name    = var.vm_name
  depends_on = [module.nic]
}

