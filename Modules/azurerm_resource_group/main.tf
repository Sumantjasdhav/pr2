resource "azurerm_resource_group" "rg_suma" {
    for_each = var.rgs
  name     = each.value.name
  location = each.value.location
}





