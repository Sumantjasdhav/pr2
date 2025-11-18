output "vm_ids" {
  value = { for k, v in azurerm_linux_virtual_machine.vms : k => v.id }
}
