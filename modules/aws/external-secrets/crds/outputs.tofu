output "helm_release_name" {
  description = "Name of the external-secrets Helm release."
  value       = helm_release.this.name
}

output "helm_release_status" {
  description = "Status of the external-secrets Helm release (e.g. deployed)."
  value       = helm_release.this.status
}

output "chart_version" {
  description = "Version of the external-secrets chart that is installed."
  value       = helm_release.this.version
}

output "namespace" {
  description = "Namespace the external-secrets operator runs in."
  value       = helm_release.this.namespace
}

output "service_account_name" {
  description = "Service account the operator runs as, and that the pod identity association is bound to."
  value       = var.service_account_name
}

# The pod identity outputs are null when create_pod_identity_association = false.
output "pod_identity_role_arn" {
  description = "ARN of the IAM role the operator assumes through pod identity."
  value       = one(aws_iam_role.pod_role[*].arn)
}

output "pod_identity_role_name" {
  description = "Name of the IAM role the operator assumes through pod identity."
  value       = one(aws_iam_role.pod_role[*].name)
}

output "pod_identity_association_id" {
  description = "ID of the EKS pod identity association for the operator's service account."
  value       = one(aws_eks_pod_identity_association.this[*].association_id)
}
