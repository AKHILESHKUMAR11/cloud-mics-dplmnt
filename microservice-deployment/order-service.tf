resource "kubernetes_service" "order_service" {

  metadata {
    name = "order-service"
  }

  spec {

    selector = {
      app = "order-service"
    }

    port {
      port        = 80
      target_port = 8081
    }

    type = "ClusterIP"
  }
}
