
# ABC Bakery - Azure Infrastructure

## Project Overview
Infrastructure automation for ABC Bakery using Terraform,
Microsoft Azure and Kubernetes.

## Infrastructure Components
- Azure Resource Group
- Virtual Network and Subnet
- Network Security Group
- Azure Container Registry
- Azure Managed Identity
- Azure Key Vault
- Azure Kubernetes Service
- Azure Log Analytics
- Azure Monitor Workspace
- Azure Managed Grafana
- Azure Recovery Services Vault

## Kubernetes Components
- Development namespace
- Staging namespace
- Production namespace
- Bakery application deployment
- Kubernetes service
- Horizontal Pod Autoscaler
- NGINX Ingress configuration

## Terraform Files
- main.tf: Azure provider and resource group
- versions.tf: Provider versions
- variables.tf: Input variables
- terraform.tfvars: Variable values
- network.tf: Network configuration
- acr.tf: Container Registry
- identity.tf: Managed Identity
- keyvault.tf: Key Vault
- monitoring.tf: Log Analytics
- aks.tf: Kubernetes cluster
- acr-role.tf: ACR permissions
- kubernetes.tf: Kubernetes namespaces
- app.tf: Application deployment
- autoscaling.tf: HPA
- ingress.tf: Ingress routing
- prometheus.tf: Monitoring workspace
- grafana.tf: Grafana
- backup.tf: Recovery Services Vault
- database.tf: Database placeholder
- outputs.tf: Terraform outputs

## Deployment Policy
Free-tier practice project.

Do not deploy chargeable resources without
reviewing Azure pricing and obtaining approval.

## Deployment Status
Infrastructure configuration in progress.
