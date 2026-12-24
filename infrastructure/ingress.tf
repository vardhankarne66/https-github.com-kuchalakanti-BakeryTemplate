
resource "kubernetes_ingress_v1" "bakery" {
  metadata {
    name      = "bakery-ingress"
    namespace = kubernetes_namespace.development.metadata[0].name

    annotations = {
      "nginx.ingress.kubernetes.io/ssl-redirect" = "false"
    }
  }

  spec {
    ingress_class_name = "nginx"

    rule {
      http {
        path {
          path      = "/"
          path_type = "Prefix"

          backend {
            service {
              name = kubernetes_service.bakery.metadata[0].name

              port {
                number = 80
              }
            }
          }
        }
      }
    }
  }
}
