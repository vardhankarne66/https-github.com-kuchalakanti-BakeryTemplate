
terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.35"
    }
  }
}

provider "kubernetes" {
  host = azurerm_kubernetes_cluster.bakery.kube_config[0].host

  client_certificate = base64decode(
    azurerm_kubernetes_cluster.bakery.kube_config[0].client_certificate
  )

  client_key = base64decode(
    azurerm_kubernetes_cluster.bakery.kube_config[0].client_key
  )

  cluster_ca_certificate = base64decode(
    azurerm_kubernetes_cluster.bakery.kube_config[0].cluster_ca_certificate
  )
}

resource "kubernetes_namespace" "development" {
  metadata {
    name = "development"
  }
}

resource "kubernetes_namespace" "staging" {
  metadata {
    name = "staging"
  }
}

resource "kubernetes_namespace" "production" {
  metadata {
    name = "production"
  }
}
