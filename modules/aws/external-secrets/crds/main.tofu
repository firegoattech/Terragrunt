resource "helm_release" "this" {
  name                            = var.helm_release_name
  chart                           = var.chart_name
  create_namespace                = var.create_namespace
  namespace                       = var.namespace
  repository                      = var.chart_repository
  values                          = [yamlencode(var.chart_values)]
  version                         = var.chart_version

  # Pod identity credentials are only injected at pod creation, so the association must exist
  # before the chart's pods start.
  depends_on = [aws_eks_pod_identity_association.this]
}
