resource "kubernetes_horizontal_pod_autoscaler_v2" "user_hpa" {

  metadata {
    name = "user-hpa"
  }

  spec {

    min_replicas = 2
    max_replicas = 5

    scale_target_ref {
      api_version = "apps/v1"
      kind        = "Deployment"
      name        = "user-service"
    }

    metric {

      type = "Resource"

      resource {
        name = "cpu"

        target {
          type                = "Utilization"
          average_utilization = 50
        }
      }
    }
  }
}

resource "kubernetes_horizontal_pod_autoscaler_v2" "order_hpa" {

  metadata {
    name = "order-hpa"
  }

  spec {

    min_replicas = 2
    max_replicas = 5

    scale_target_ref {
      api_version = "apps/v1"
      kind        = "Deployment"
      name        = "order-service"
    }

    metric {

      type = "Resource"

      resource {
        name = "cpu"

        target {
          type                = "Utilization"
          average_utilization = 50
        }
      }
    }
  }
}
