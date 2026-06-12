resource "kubernetes_ingress_v1" "microservice_ingress" {

  metadata {
    name = "microservice-ingress"

    annotations = {
      "kubernetes.io/ingress.class"               = "alb"
      "alb.ingress.kubernetes.io/scheme"          = "internet-facing"
      "alb.ingress.kubernetes.io/target-type"     = "ip"
      "alb.ingress.kubernetes.io/listen-ports"    = "[{\"HTTP\":80}]"
    }
  }

  spec {

    rule {

      http {

        path {
          path      = "/users"
          path_type = "Prefix"

          backend {
            service {
              name = "user-service"

              port {
                number = 80
              }
            }
          }
        }

        path {
          path      = "/orders"
          path_type = "Prefix"

          backend {
            service {
              name = "order-service"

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
