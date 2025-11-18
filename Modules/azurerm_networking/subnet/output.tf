# output "subnet_id" {
#   value = {for k, s in azurerm_subnet.subnets : 
#   k => s.id}
# }

output "subnet_ids" {
  value = {
    for k, v in azurerm_subnet.subnets : k => v.id
  }
}
