variable "metastore_id" {
  description = "Unity Catalog metastore ID where the catalog will be created."
  type        = string
}

variable "catalog_name" {
  description = "Name of the catalog to create."
  type        = string
}

variable "workspace_ids" {
  description = "Workspace IDs that should be bound to the catalog."
  type        = list(number)
  default     = []
}

variable "comment" {
  description = "Optional catalog comment/description."
  type        = string
  default     = null
}

variable "owner" {
  description = "Optional owner for the catalog."
  type        = string
  default     = null
}

variable "storage_root" {
  description = "Optional storage root for a managed catalog."
  type        = string
  default     = null
}

variable "isolation_mode" {
  description = "Catalog isolation mode. Use ISOLATED when creating workspace bindings."
  type        = string
  default     = "ISOLATED"

  validation {
    condition     = contains(["ISOLATED", "OPEN"], var.isolation_mode)
    error_message = "isolation_mode must be either ISOLATED or OPEN."
  }
}

variable "force_destroy" {
  description = "Delete catalog even if it contains schemas/tables."
  type        = bool
  default     = false
}

variable "properties" {
  description = "Optional catalog properties."
  type        = map(string)
  default     = {}
}

variable "binding_type" {
  description = "Workspace binding type for each workspace ID."
  type        = string
  default     = "BINDING_TYPE_READ_WRITE"

  validation {
    condition = contains(
      ["BINDING_TYPE_READ_WRITE", "BINDING_TYPE_READ_ONLY"],
      var.binding_type
    )
    error_message = "binding_type must be BINDING_TYPE_READ_WRITE or BINDING_TYPE_READ_ONLY."
  }
}
