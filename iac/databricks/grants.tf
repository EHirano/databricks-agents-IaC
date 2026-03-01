/*
  Minimal grants configuration: grant a small set of privileges to one group.
*/

resource "databricks_grants" "catalog_grants" {
  catalog = databricks_catalog.dev_catalog.name

  grant {
    principal  = var.data_engineers_group
    privileges = ["USE_CATALOG", "CREATE_SCHEMA"]
  }
}

resource "databricks_grants" "schema_grants" {
  schema = databricks_schema.example_schema.id

  grant {
    principal  = var.data_engineers_group
    privileges = ["USE_SCHEMA", "SELECT"]
  }
}
