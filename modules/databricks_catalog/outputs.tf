output "catalog_id" {
  description = "ID of the created catalog."
  value       = databricks_catalog.this.id
}

output "catalog_name" {
  description = "Name of the created catalog."
  value       = databricks_catalog.this.name
}

output "workspace_bindings" {
  description = "Workspace binding resources keyed by workspace ID."
  value       = { for workspace_id, binding in databricks_catalog_workspace_binding.this : workspace_id => binding.id }
}
