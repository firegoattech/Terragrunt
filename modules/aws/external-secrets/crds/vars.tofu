variable "chart_name" {
  type = string
}

# Left unset (null) for a local chart path in `chart_name`, which the helm provider requires
# repository to be omitted for.
variable "chart_repository" {
  type    = string
  default = null
}

variable "chart_values" {
  type = any
}

# Left unset (null) to use whatever version the chart itself declares, which is the local-chart
# norm since there's no repository index to resolve a version against.
variable "chart_version" {
  type    = string
  default = null
}

variable "cluster_name" {
  type = string
}

variable "create_namespace" {
  type = bool
  default = true
}

variable "create_pod_identity_association" {
  type    = bool
  default = true
}

variable "helm_release_name" {
  type = string
}

variable "namespace" {
  type = string
  default = "default"
}

variable "pod_identity_policies" {
  type = list(object({
    effect    = string
    actions   = list(string)
    resources = list(string)
  }))
  default = []
}

variable "pod_identity_role_name" {
  type = string
}

variable "service_account_name" {
  type = string
  default = null
}

variable "tags" {
  type = map(string)
  default = {}
}
