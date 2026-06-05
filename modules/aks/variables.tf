
variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "uai" {
  type = string
}

variable "aks_name" {
  type = string
}

variable "dns_prefix" {
  type = string
}

variable "node_count" {
  type = number
}
variable "vm_size" {
  type = string
}

variable "subnet_id" {
  type = string
  
}
variable "uai_type" {
  type = string 
  
}
variable "loadbalancer_sku" {
  type = string
  
}
variable "networking_policy" {
  type = string
  
}
variable "service_cidr" {
  type = string
}

variable "dns_service_ip" {
  type = string
}
