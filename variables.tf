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
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_hyperv_replication_policy_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.hyperv_site_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_hyperv_replication_policy_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.policy_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

