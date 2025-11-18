rgs1 = {
    rg = {
name = "rg_monoapp"
location = "centralindia"
}
}

vnets = {
    vnet1 = {
name =  "vnetmonoapp"
    location = "centralindia"
resource_group_name = "rg_monoapp"
}
}
subnets = {
  subnet1 = {
    name = "subnet-frontend"
    resource_group_name = "rg_monoapp"
    virtual_network_name = "vnet-monoapp"
    address_prefixes = ["10.0.1.0/24"]

  }
  subnet2 = {
    name = "subnet-backend"
    resource_group_name = "rg_monoapp"
virtual_network_name = "vnet-monoapp"
address_prefixes = ["10.0.2.0/24"]  
}}

nic = {
  nic1 = {
    name                = "frontend-nic"
    location            = "eastus"
    resource_group_name = "rg_monoapp"
    subnet_name         = "frontend-subnet"
    vnet_name           = "vnet-monoapp"
    subnet_key = "subnet1"
  }

  nic2 = {
    name                = "backend-nic"
    location            = "eastus"
    resource_group_name = "rg_monoapp"
    subnet_name         = "backend-subnet"
    vnet_name           = "vnet-monoapp"
  
  subnet_key = "subnet2"
}
}

vms = {
  vm1 = {
    name                = "frontend-vm"
    resource_group_name = "rg_monoapp"
    location            = "eastus"
    size                = "Standard_B1s"
    kv_name             = "kv-monoapp"
    rg_name             = "rg_monoapp"
  admin_username      = "@Admin123"
    network_interface_ids = module.nic.nic_ids["nic1"]

  }

  vm2 = {
    name                = "backend-vm"
    resource_group_name = "rg_monoapp"
    location            = "eastus"
    size                = "Standard_B1s"
    kv_name             = "kv-monoapp"
    rg_name             = "rg_monoapp"
    admin_username      = "@Admin123"
    network_interface_ids = module.nic.nic_ids["nic2"]

  }
}

key_vault = {
  name = "kv_monoapp"
  location = "eastus"
 resource_group_name = "rg_momoapp" 
}


pips = {
    pip1 = {
name = "frontend_pip"
resource_group_name = "rg_monoapp"
location = "eastus"
allocation_method = "static"
sku = "standard"
    }
    pip2 = {
       name = "frontend_pip"
resource_group_name = "rg_monoapp"
location = "eastus"
allocation_method = "static"
sku = "standard"
    }
}

