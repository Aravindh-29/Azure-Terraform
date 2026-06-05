resource "azurerm_user_assigned_identity" "aks-identity" {
  name = var.uai
  location = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_kubernetes_cluster" "aks" {
  name =  var.aks_name
  location = var.location
  resource_group_name = var.resource_group_name
    dns_prefix = var.dns_prefix
    
    oidc_issuer_enabled       = true
  workload_identity_enabled = true
    private_cluster_enabled = false

    default_node_pool {
      name = "system"
        node_count = var.node_count
        vm_size = var.vm_size
        vnet_subnet_id = var.subnet_id
        
    }

    identity {
      type = var.uai_type
      identity_ids = [azurerm_user_assigned_identity.aks-identity.id]
    }

    network_profile {
        network_plugin = "azure"
      load_balancer_sku = var.loadbalancer_sku
      network_policy = var.networking_policy

      service_cidr = var.service_cidr
      dns_service_ip = var.dns_service_ip
    }
    depends_on = [ azurerm_user_assigned_identity.aks-identity ]
}

