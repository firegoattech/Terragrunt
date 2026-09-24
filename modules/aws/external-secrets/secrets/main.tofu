resource "kubernetes_manifest" "cluster_secret_stores" {
  count = length(var.cluster_secret_stores)
  manifest = yamldecode(templatefile("${path.module}/templates/cluster_secret_store.tftpl", var.cluster_secret_stores[count.index]))
}

resource "kubernetes_namespace_v1" "this" {
  for_each = toset([for s in var.secret_stores : s.namespace if s.create_namespace])
  metadata {
    name = each.value
  }
}

resource "kubernetes_manifest" "secret_stores" {
  count = length(var.secret_stores)
  manifest = yamldecode(templatefile("${path.module}/templates/secret_store.tftpl", var.secret_stores[count.index]))

  depends_on = [kubernetes_namespace_v1.this]
}

resource "kubernetes_manifest" "external_secrets" {
  count = length(var.external_secrets)
  manifest = yamldecode(templatefile("${path.module}/templates/external_secret.tftpl", var.external_secrets[count.index]))

  depends_on = [kubernetes_namespace_v1.this, kubernetes_manifest.cluster_secret_stores, kubernetes_manifest.secret_stores]
}
