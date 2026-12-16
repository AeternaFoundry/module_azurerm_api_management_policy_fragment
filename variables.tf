variable "api_management_policy_fragments" {
  description = <<EOT
Map of api_management_policy_fragments, attributes below
Required:
    - api_management_id
    - name
    - value
Optional:
    - description
    - format
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    api_management_id = string
    name              = string
    value             = string
    description       = optional(string)
    format            = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_policy_fragments : (
        can(regex("^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$", v.name))
      )
    ])
    error_message = "[from validate.ApiManagementChildName: must match ^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_policy_fragments : (
        v.format == null || (contains(["rawxml", "xml"], v.format))
      )
    ])
    error_message = "must be one of: \"rawxml\", \"xml\""
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

