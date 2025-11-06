# Azure Quotes App

This project is a public web application hosted on Azure. It connects to an Azure SQL Database containing famous quotes and displays a random quote every time the site is accessed.

## Steps to Deploy

1. **Install tools**: Terraform, Azure CLI, Python
2. **Login to Azure**:
   ```bash
   az login
   ```
3. **Provision infrastructure**:
   ```bash
   cd infra
   terraform init
   terraform apply
   ```
4. **Seed the database**:
   ```bash
   sqlcmd -S <server-name>.database.windows.net -U sqladminuser -P "P@ssword1234!" -d quotesdb -i ../init_db.sql
   ```
5. **Deploy the web app**:
   ```bash
   az webapp up --name quotes-web-app --resource-group quotes-rg --runtime "PYTHON:3.10"
   ```
6. Visit:
   ```
   https://quotes-web-app.azurewebsites.net/
   ```
