locals {
  # Admin access at the K8S (not AWS/EKS) level is granted here
  cluster_admins = [
    "arn:aws:iam::508471420176:user/jonathan",
    # Atlantis assumes this role to run Terraform, including the Helm/K8S units in this cluster
    "arn:aws:iam::508471420176:role/Terraform",
  ]
  cluster_name           = "ops"
  endpoint_public_access = true
  kubernetes_version     = "1.36"
  tags = {
    Cluster = local.cluster_name
  }
}
