resource "azurerm_postgresql_flexible_server" "pg_server" {
  name                          = lower("pg-${var.name_prefix}-${var.humber_id}")
  resource_group_name           = var.resource_group_name
  location                      = var.location
  version                       = "13"
  administrator_login           = var.admin_username
  administrator_password        = var.admin_password
  sku_name                      = "GP_Standard_D2s_v3"
  storage_mb                    = 32768
  backup_retention_days         = 7
  geo_redundant_backup_enabled  = false
  public_network_access_enabled = true
  tags                          = var.tags
}

resource "azurerm_postgresql_flexible_server_database" "pg_database" {
  name      = "assignmentdb"
  server_id = azurerm_postgresql_flexible_server.pg_server.id
  charset   = "UTF8"
  collation = "en_US.utf8"
}
