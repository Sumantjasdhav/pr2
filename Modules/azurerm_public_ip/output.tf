output "public_ip_id" {
  value = {for k, p in azazurerm_public_ip.pip : 
  k => p.id }
}