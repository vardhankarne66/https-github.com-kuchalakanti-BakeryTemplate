
resource_group_name = "rg-bakery-dev-ne"
location            = "North Europe"
environment         = "development"
project_name        = "bakery"

vnet_address_space        = ["10.0.0.0/16"]
aks_subnet_address_prefix = ["10.0.1.0/24"]

node_count   = 1
node_vm_size = "Standard_B2s"

acr_sku = "Basic"

db_name = "bakerydb"

tags = {
  project     = "bakery"
  environment = "development"
  managed_by  = "terraform"
}
