variable "cluster_secret_stores" {
  type = list(object({
    name = string
    region = string
  }))
}

variable "secret_stores" {
  type = list(object({
    name = string
    namespace = optional(string, "default")
    # Only set this for a namespace nothing else owns. Destroying this unit deletes the namespace
    # and everything in it.
    create_namespace = optional(bool, false)
    provider_name = optional(string, "aws")
    provider_service = optional(string, "ParameterStore")
    provider_region = string
  }))
}

variable "external_secrets" {
  type = list(object({
    name = string
    namespace = optional(string, "default")
    refresh_interval = optional(string, "1h")
    secret_store_name = string
    secret_store_kind = optional(string, "SecretStore")
    secret_target_name = string
    secret_values = list(object({
      secret_key = string
      remote_ref = object({
        key = string
        # Only needed when the remote value is JSON and you want a single field out of it
        property = optional(string)
      })
    }))
  }))
}

variable "tags" {
  type = map(string)
  default = {}
}
