output "cluster_secret_store_names" {
  description = "Names of the created ClusterSecretStores. Reference these with secret_store_kind = \"ClusterSecretStore\"."
  value       = [for m in kubernetes_manifest.cluster_secret_stores : m.manifest.metadata.name]
}

output "secret_stores" {
  description = "Created SecretStores, keyed by \"<namespace>/<name>\"."
  value = {
    for m in kubernetes_manifest.secret_stores : "${m.manifest.metadata.namespace}/${m.manifest.metadata.name}" => {
      name      = m.manifest.metadata.name
      namespace = m.manifest.metadata.namespace
    }
  }
}

# The target Secret is what workloads actually mount/reference, so it's surfaced alongside the
# ExternalSecret that manages it.
output "external_secrets" {
  description = "Created ExternalSecrets, keyed by \"<namespace>/<name>\", with the store they read from and the Kubernetes Secret they write to."
  value = {
    for m in kubernetes_manifest.external_secrets : "${m.manifest.metadata.namespace}/${m.manifest.metadata.name}" => {
      name               = m.manifest.metadata.name
      namespace          = m.manifest.metadata.namespace
      secret_store_name  = m.manifest.spec.secretStoreRef.name
      secret_store_kind  = m.manifest.spec.secretStoreRef.kind
      target_secret_name = m.manifest.spec.target.name
    }
  }
}
