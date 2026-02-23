terraform {
  required_version = ">= 1.3.0"

  required_providers {
    databricks = {
      source  = "databricks/databricks"
      version = ">= 1.35.0"
    }
  }
}

provider "databricks" {
  host  = var.databricks_host
  token = var.databricks_token
}

module "test_catalog" {
  source = "./modules/databricks_catalog"

  metastore_id = var.metastore_id
  catalog_name = var.catalog_name
  workspace_ids = var.workspace_ids

  comment       = "Catalog created by module smoke test"
  owner         = var.catalog_owner
  isolation_mode = "ISOLATED"
  binding_type   = "BINDING_TYPE_READ_WRITE"
  force_destroy = false

  properties = {
    environment = "dev"
    managed_by  = "terraform"
  }
}

output "test_catalog_name" {
  value = module.test_catalog.catalog_name
}

output "test_catalog_id" {
  value = module.test_catalog.catalog_id
}

variable "databricks_host" {
  description = "Databricks workspace URL, e.g. https://adb-1234567890123456.10.azuredatabricks.net"
  type        = string
}

variable "databricks_token" {
  description = "Databricks PAT used by the Terraform provider."
  type        = string
  sensitive   = true
}

variable "metastore_id" {
  description = "Unity Catalog metastore ID."
  type        = string
}

variable "catalog_name" {
  description = "Name of the test catalog to create."
  type        = string
  default     = "codex_catalog_test"
}

variable "catalog_owner" {
  description = "Optional owner for the test catalog."
  type        = string
  default     = null
}

variable "workspace_ids" {
  description = "Workspace IDs that should be able to access the catalog."
  type        = list(number)
  default     = []
}
