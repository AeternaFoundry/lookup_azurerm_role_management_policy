variable "role_management_policy_lookup" {
  description = <<EOT
Map of role_management_policy_lookup, attributes below
Required:
    - role_definition_id
    - scope
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    role_definition_id = string
    scope              = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.role_management_policy_lookup : (
        can(regex("/providers/Microsoft.Authorization/roleDefinitions/[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}", v.role_definition_id))
      )
    ])
    error_message = "should be in the format /providers/Microsoft.Authorization/roleDefinitions/00000000-0000-0000-0000-000000000000"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

