# databricks-temp

Terraform module and sample configuration for creating a Unity Catalog catalog and binding it to one or more Databricks workspaces.

## Files

- `modules/databricks_catalog`: Reusable module that creates:
  - `databricks_catalog`
  - `databricks_catalog_workspace_binding` (one per workspace ID)
- `main.tf`: Root sample that invokes the module.
- `terraform.tfvars.example`: Example input values for testing.

## Quick start

1. Update `terraform.tfvars.example` with real values and save as `terraform.tfvars`.
2. Run `terraform init`.
3. Run `terraform plan`.
4. Run `terraform apply`.
