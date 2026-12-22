
variable "resource_group_name" {
  description = "Name of the bakery Azure resource group"
  type        = string
  default     = "rg-bakery-dev-ne"
}

variable "location" {
  description = "Azure region for bakery infrastructure"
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
