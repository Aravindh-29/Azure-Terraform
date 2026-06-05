# -----------------------------
# Resource Group
# -----------------------------
resource_group_name = "rg-dev-aks"
location            = "East US"

# -----------------------------
# Virtual Network
# -----------------------------
vnet_name     = "vnet-dev"
address_space = ["10.0.0.0/16"]

subnet_name    = "aks-subnet"
subnet_address = ["10.0.1.0/24"]

# -----------------------------
# User Assigned Identity
# -----------------------------
uai = "uai-dev-aks"

# -----------------------------
# AKS
# -----------------------------
aks_name   = "aks-dev"
dns_prefix = "aksdev"

node_count = 2
vm_size    = "Standard_D2s_v7"

uai_type = "UserAssigned"

loadbalancer_sku = "standard"

networking_policy = "azure"
service_cidr   = "172.16.0.0/16"
dns_service_ip = "172.16.0.10"

# -- subscription id for azure cli login

subscription_id = "b728b3c2-63af-48de-be50-858f37d033c7"

# -- ACR
acr_name = "acrdevaks2026"
acr_sku = "Basic"