resource "kubernetes_pod_disruption_budget_v1" "user_pdb" {

  metadata {
    name = "user-pdb"
  }

  spec {

    min_available = "1"

    selector {
      match_labels = {
        app = "user-service"
      }
    }
  }
}

resource "kubernetes_pod_disruption_budget_v1" "order_pdb" {

  metadata {
    name = "order-pdb"
  }

  spec {

    min_available = "1"

    selector {
      match_labels = {
        app = "order-service"
      }
    }
  }
}
