output "aks_principal_id" {
  value = azurerm_user_assigned_identity.aks-identity.principal_id
}