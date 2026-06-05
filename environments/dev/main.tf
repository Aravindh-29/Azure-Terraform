module "resource_group" {
  source              = "../../modules/resource-group"
  resource_group_name = var.resource_group_name
  location            = var.location

}

module "networking" {
  source              = "../../modules/networking"
  vnet_name           = var.vnet_name
  subnet_name         = var.subnet_name
  subnet_address      = var.subnet_address
  resource_group_name = var.resource_group_name
  location            = var.location
  address_space       = var.address_space

  depends_on = [ module.resource_group ]
}


module "azurerm_kubernetes_cluster" {
  source              = "../../modules/aks"
  aks_name            = var.aks_name
  dns_prefix          = var.dns_prefix
  node_count          = var.node_count
  vm_size             = var.vm_size
  subnet_id           = module.networking.subnet_id
  uai                 = var.uai
  uai_type            = var.uai_type
  loadbalancer_sku    = var.loadbalancer_sku
  networking_policy   = var.networking_policy
  resource_group_name = var.resource_group_name
  location            = var.location
  service_cidr = var.service_cidr
  dns_service_ip = var.dns_service_ip

  depends_on = [module.resource_group, module.networking]
}

module "acr" {
  source = "../../modules/acr"
  acr_name = var.acr_name
  resource_group_name = var.resource_group_name
  location = var.location
  acr_sku = var.acr_sku
  aks_principal_id = module.azurerm_kubernetes_cluster.aks_principal_id
  depends_on = [module.resource_group, module.networking, module.azurerm_kubernetes_cluster]
}

