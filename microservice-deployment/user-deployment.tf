resource "kubernetes_deployment" "user_service" {

  metadata {
    name = "user-service"
  }

  spec {
    replicas = 2

    selector {
      match_labels = {
        app = "user-service"
      }
    }

    template {

      metadata {
        labels = {
          app = "user-service"
        }
      }

      spec {

        container {
          name  = "user-service"

          image = "288743750035.dkr.ecr.ap-south-1.amazonaws.com/user-service:v1"

          port {
            container_port = 8080
          }
        }
      }
    }
  }
}
