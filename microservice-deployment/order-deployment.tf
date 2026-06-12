resource "kubernetes_deployment" "order_service" {

  metadata {
    name = "order-service"
  }

  spec {
    replicas = 2

    selector {
      match_labels = {
        app = "order-service"
      }
    }

    template {

      metadata {
        labels = {
          app = "order-service"
        }
      }

      spec {

        container {

          name  = "order-service"

          image = "288743750035.dkr.ecr.ap-south-1.amazonaws.com/order-service:v1"

          port {
            container_port = 8081
          }
        }
      }
    }
  }
}
