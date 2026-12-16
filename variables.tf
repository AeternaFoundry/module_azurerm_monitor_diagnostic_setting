variable "monitor_diagnostic_settings" {
  description = <<EOT
Map of monitor_diagnostic_settings, attributes below
Required:
    - name
    - target_resource_id
Optional:
    - eventhub_authorization_rule_id
    - eventhub_name
    - log_analytics_destination_type
    - log_analytics_workspace_id
    - partner_solution_id
    - storage_account_id
    - enabled_log (block):
        - category (optional)
        - category_group (optional)
    - enabled_metric (block):
        - category (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                           = string
    target_resource_id             = string
    eventhub_authorization_rule_id = optional(string)
    eventhub_name                  = optional(string)
    log_analytics_destination_type = optional(string)
    log_analytics_workspace_id     = optional(string)
    partner_solution_id            = optional(string)
    storage_account_id             = optional(string)
    enabled_log = optional(list(object({
      category       = optional(string)
      category_group = optional(string)
    })))
    enabled_metric = optional(list(object({
      category = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.monitor_diagnostic_settings : (
        (!can(regex("[<>*%&:\\\\?+\\/]+", v.name))) && (length(v.name) >= 1 && length(v.name) <= 260)
      )
    ])
    error_message = "all of: characters <, >, *, %, &, :, \\, ?, +, / are not allowed; must be between 1 and 260 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_diagnostic_settings : (
        (can(regex("^(/[^/]+/[^/]+)+$", v.target_resource_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.target_resource_id)))
      )
    ])
    error_message = "any of: must be a valid Azure resource ID; must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_diagnostic_settings : (
        v.eventhub_name == null || (can(regex("^[a-zA-Z0-9]([-._a-zA-Z0-9]{0,254}[a-zA-Z0-9])?$", v.eventhub_name)))
      )
    ])
    error_message = "The event hub name can contain only letters, numbers, periods (.), hyphens (-),and underscores (_), up to 256 characters, and it must begin and end with a letter or number."
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_diagnostic_settings : (
        v.eventhub_authorization_rule_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.eventhub_authorization_rule_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_diagnostic_settings : (
        v.log_analytics_workspace_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.log_analytics_workspace_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_diagnostic_settings : (
        v.storage_account_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.storage_account_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_diagnostic_settings : (
        v.partner_solution_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.partner_solution_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_diagnostic_settings : (
        v.log_analytics_destination_type == null || (contains(["Dedicated", "AzureDiagnostics"], v.log_analytics_destination_type))
      )
    ])
    error_message = "must be one of: \"Dedicated\", \"AzureDiagnostics\""
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_diagnostic_settings : (
        v.enabled_log == null || alltrue([for item in v.enabled_log : (item.category == null || (length(item.category) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_diagnostic_settings : (
        v.enabled_log == null || alltrue([for item in v.enabled_log : (item.category_group == null || (length(item.category_group) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_diagnostic_settings : (
        v.enabled_metric == null || alltrue([for item in v.enabled_metric : (length(item.category) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
}

