output "get-credentials-link" {
  value = "az aks get-credentials --resource-group ${var.resource_group_name} --name ${var.aks_name}"
}