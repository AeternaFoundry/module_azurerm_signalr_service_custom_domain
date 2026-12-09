variable "signalr_service_custom_domains" {
  description = <<EOT
Map of signalr_service_custom_domains, attributes below
Required:
    - domain_name
    - name
    - signalr_custom_certificate_id
    - signalr_service_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    domain_name                   = string
    name                          = string
    signalr_custom_certificate_id = string
    signalr_service_id            = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.signalr_service_custom_domains : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.signalr_service_custom_domains : (
        length(v.domain_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

