terraform {
  required_providers {
    databricks = {
      source = "databricks/databricks"
    }
  }
}

resource "databricks_catalog" "this" {
  name          = var.catalog_name
  metastore_id  = var.metastore_id
  comment       = var.comment
  owner         = var.owner
  storage_root  = var.storage_root
  isolation_mode = var.isolation_mode
  force_destroy = var.force_destroy
  properties    = var.properties
}

resource "databricks_catalog_workspace_binding" "this" {
  for_each       = toset(var.workspace_ids)
  securable_name = databricks_catalog.this.name
  workspace_id   = each.value
  binding_type   = var.binding_type

  lifecycle {
    precondition {
      condition     = var.isolation_mode == "ISOLATED"
      error_message = "Catalog isolation_mode must be ISOLATED when workspace_ids are provided."
    }
  }
}
