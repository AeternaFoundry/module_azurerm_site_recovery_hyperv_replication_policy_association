variable "site_recovery_hyperv_replication_policy_associations" {
  description = <<EOT
Map of site_recovery_hyperv_replication_policy_associations, attributes below
Required:
    - hyperv_site_id
    - name
    - policy_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    hyperv_site_id = string
    name           = string
    policy_id      = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_hyperv_replication_policy_associations : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

