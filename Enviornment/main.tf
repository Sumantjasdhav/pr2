module "resource_group1" {
  source = "../Modules/azurerm_resource_group"
  rgs = var.rgs1
}
 
module "vnets" {
  source = "../Modules/azurerm_networking/VNet"
  vnets = var.vnets
  depends_on = [ module.resource_group1 ]
}

module "subnets" {
  source = "../Modules/azurerm_networking/subnet"
  subnets = var.subnets
  depends_on = [ module.vnets ]
}


module "key_vault" {
  source = "../Modules/azurerm_key_vault"

  key_vaults = {
    kv1 = {
      name                = "kv-monoapp"
      location            = "eastus"
      resource_group_name = "rg_monoapp"
      depends_on =[module.vnets]
    }
  }

  secrets = {
    secret1 = {
      name   = "vm-username"
      value  = "azureadmin"
      kv_key = "kv1"
    }
    secret2 = {
      name   = "vm-password"
      value  = "Admin@1234"
      kv_key = "kv1"
    }
  }
  depends_on = [module.resource_group1, module.subnets]

}

module "nic" {
  source = "../Modules/azurerm_nic"
  nics   = var.nic
  subnets = module.subnets.subnet_ids
  depends_on = [ module.subnets ]
}

#call to vm
module "vms" {
  source  = "../Modules/azurerm_linux_virtual machine"
  vms     = var.vms
  nic_ids = module.nic.nic_ids
  depends_on = [ module.nic, module.key_vault ]
  
}
