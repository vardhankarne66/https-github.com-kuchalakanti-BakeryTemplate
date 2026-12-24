
variable "resource_group_name" {
  description = "ABC Bakery resource group"
  type        = string
  default     = "rg-bakery-dev-ne"
}

variable "location" {
  description = "Azure deployment region"
  type        = string
  default     = "North Europe"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "bakery"
}

variable "vnet_address_space" {
  description = "Virtual network address space"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "aks_subnet_address_prefix" {
  description = "AKS subnet address range"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

variable "kubernetes_version" {
  description = "Kubernetes version; null uses Azure default"
  type        = string
  default     = null
}

variable "node_count" {
  description = "Development AKS node count"
  type        = number
  default     = 1
}

variable "node_vm_size" {
  description = "AKS node virtual machine size"
  type        = string
  default     = "Standard_B2s"
}

variable "acr_sku" {
  description = "Azure Container Registry SKU"
  type        = string
  default     = "Basic"
}

variable "db_name" {
  description = "Bakery database name"
  type        = string
  default     = "bakerydb"
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default = {
    project    = "bakery"
    managed_by = "terraform"
  }
}
