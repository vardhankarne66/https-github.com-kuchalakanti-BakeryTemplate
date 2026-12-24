
resource "kubernetes_deployment" "bakery" {
  metadata {
    name      = "bakery-app"
    namespace = kubernetes_namespace.development.metadata[0].name

    labels = {
      app = "bakery"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "bakery"
      }
    }

    template {
      metadata {
        labels = {
          app = "bakery"
        }
      }

      spec {
        container {
          name  = "bakery"
          image = "nginx:latest"

          port {
            container_port = 80
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "bakery" {
  metadata {
    name      = "bakery-service"
    namespace = kubernetes_namespace.development.metadata[0].name
  }

  spec {
    selector = {
      app = "bakery"
    }

    port {
      port        = 80
      target_port = 80
    }

    type = "ClusterIP"
  }
}
