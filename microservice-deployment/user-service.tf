resource "kubernetes_service" "user_service" {

  metadata {
    name = "user-service"
  }

  spec {

    selector = {
      app = "user-service"
    }

    port {
      port        = 80
      target_port = 8080
    }

    type = "ClusterIP"
  }
}
