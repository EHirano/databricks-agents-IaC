resource "databricks_catalog" "dev_catalog" {
  name = var.catalog_name
  comment = "Development catalog created via Terraform"
}

resource "databricks_schema" "example_schema" {
  name         = var.schema_name
  catalog_name = databricks_catalog.dev_catalog.name
  comment      = "Example schema in the dev catalog"
}
