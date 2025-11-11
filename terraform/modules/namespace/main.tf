# modules/namespace/main.tf
resource "kubernetes_namespace" "this" {
  for_each = var.namespaces
  metadata {
    name = each.key
    labels = merge({ tenant = each.key }, each.value.labels)
  }
}

resource "kubernetes_resource_quota" "this" {
  for_each = var.namespaces
  metadata {
    name      = "rq-${each.key}"
    namespace = each.key
  }
  spec {
    hard = {
      "requests.cpu"    = each.value.cpu_request
      "requests.memory" = each.value.memory_request
      pods               = each.value.pods
    }
  }
}
