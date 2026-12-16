variable "data_protection_backup_instance_kubernetes_clusters" {
  description = <<EOT
Map of data_protection_backup_instance_kubernetes_clusters, attributes below
Required:
    - backup_policy_id
    - kubernetes_cluster_id
    - location
    - name
    - snapshot_resource_group_name
    - vault_id
Optional:
    - backup_datasource_parameters (block):
        - cluster_scoped_resources_enabled (optional)
        - excluded_namespaces (optional)
        - excluded_resource_types (optional)
        - included_namespaces (optional)
        - included_resource_types (optional)
        - label_selectors (optional)
        - volume_snapshot_enabled (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    backup_policy_id             = string
    kubernetes_cluster_id        = string
    location                     = string
    name                         = string
    snapshot_resource_group_name = string
    vault_id                     = string
    backup_datasource_parameters = optional(object({
      cluster_scoped_resources_enabled = optional(bool)
      excluded_namespaces              = optional(list(string))
      excluded_resource_types          = optional(list(string))
      included_namespaces              = optional(list(string))
      included_resource_types          = optional(list(string))
      label_selectors                  = optional(list(string))
      volume_snapshot_enabled          = optional(bool)
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_protection_backup_instance_kubernetes_clusters : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_protection_backup_instance_kubernetes_clusters : (
        can(regex("^(/[^/]+/[^/]+)+$", v.vault_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_protection_backup_instance_kubernetes_clusters : (
        can(regex("^(/[^/]+/[^/]+)+$", v.backup_policy_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_protection_backup_instance_kubernetes_clusters : (
        can(regex("^(/[^/]+/[^/]+)+$", v.kubernetes_cluster_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_protection_backup_instance_kubernetes_clusters : (
        length(v.snapshot_resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_protection_backup_instance_kubernetes_clusters : (
        !endswith(v.snapshot_resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_protection_backup_instance_kubernetes_clusters : (
        length(v.snapshot_resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_protection_backup_instance_kubernetes_clusters : (
        can(regex("^[-\\w._()]+$", v.snapshot_resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

