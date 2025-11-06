terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# ✅ Use a region that allows both SQL and Web App (like Central US or West Europe)
resource "azurerm_resource_group" "rg" {
  name     = "quotes-rg"
  location = "Central US"
}

# ✅ Updated MSSQL Server
resource "azurerm_mssql_server" "sql" {
  name                         = "quotes-sqlserver"
  resource_group_name          = azurerm_resource_group.rg.name
  location                     = azurerm_resource_group.rg.location
  version                      = "12.0"
  administrator_login          = "sqladminuser"
  administrator_login_password = "P@ssword1234!"
  public_network_access_enabled = true
}

# ✅ Updated MSSQL Database
resource "azurerm_mssql_database" "quotesdb" {
  name      = "quotesdb"
  server_id = azurerm_mssql_server.sql.id
  sku_name  = "S0"
}

# ✅ Use Basic Plan instead of Premium (solves quota issue)
resource "azurerm_service_plan" "plan" {
  name                = "quotes-app-plan"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  os_type             = "Linux"
  sku_name            = "B1"
}

# ✅ Linux Web App
resource "azurerm_linux_web_app" "app" {
  name                = "quotes-web-app"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  service_plan_id     = azurerm_service_plan.plan.id

  site_config {
    application_stack {
      python_version = "3.10"
    }
  }

  app_settings = {
    "DB_SERVER" = azurerm_mssql_server.sql.fully_qualified_domain_name
    "DB_NAME"   = azurerm_mssql_database.quotesdb.name
    "DB_USER"   = "sqladminuser"
    "DB_PASS"   = "P@ssword1234!"
  }

  https_only = true
}
