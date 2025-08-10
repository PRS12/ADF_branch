#!/bin/bash

# Azure Data Factory Deployment Script
# This script deploys the ADF infrastructure and imports pipeline components

set -e

# Configuration
RESOURCE_GROUP_NAME="rg-adf-webapi"
LOCATION="eastus"
SUBSCRIPTION_ID="" # Set your subscription ID

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}Starting Azure Data Factory deployment...${NC}"

# Check if Azure CLI is installed
if ! command -v az &> /dev/null; then
    echo -e "${RED}Azure CLI is not installed. Please install it first.${NC}"
    exit 1
fi

# Login to Azure (if not already logged in)
echo -e "${YELLOW}Checking Azure login status...${NC}"
az account show > /dev/null 2>&1 || {
    echo -e "${YELLOW}Please login to Azure...${NC}"
    az login
}

# Set subscription if provided
if [ ! -z "$SUBSCRIPTION_ID" ]; then
    echo -e "${YELLOW}Setting subscription to: $SUBSCRIPTION_ID${NC}"
    az account set --subscription "$SUBSCRIPTION_ID"
fi

# Create resource group
echo -e "${YELLOW}Creating resource group: $RESOURCE_GROUP_NAME${NC}"
az group create \
    --name "$RESOURCE_GROUP_NAME" \
    --location "$LOCATION"

# Deploy ARM template
echo -e "${YELLOW}Deploying Azure Data Factory infrastructure...${NC}"
DEPLOYMENT_OUTPUT=$(az deployment group create \
    --resource-group "$RESOURCE_GROUP_NAME" \
    --template-file "arm-templates/main.json" \
    --parameters "arm-templates/parameters.json" \
    --output json)

# Extract output values
DATA_FACTORY_NAME=$(echo $DEPLOYMENT_OUTPUT | jq -r '.properties.outputs.dataFactoryName.value')
STORAGE_ACCOUNT_NAME=$(echo $DEPLOYMENT_OUTPUT | jq -r '.properties.outputs.storageAccountName.value')
KEY_VAULT_NAME=$(echo $DEPLOYMENT_OUTPUT | jq -r '.properties.outputs.keyVaultName.value')
ADF_PRINCIPAL_ID=$(echo $DEPLOYMENT_OUTPUT | jq -r '.properties.outputs.dataFactoryIdentityPrincipalId.value')

echo -e "${GREEN}Infrastructure deployed successfully!${NC}"
echo -e "${GREEN}Data Factory: $DATA_FACTORY_NAME${NC}"
echo -e "${GREEN}Storage Account: $STORAGE_ACCOUNT_NAME${NC}"
echo -e "${GREEN}Key Vault: $KEY_VAULT_NAME${NC}"

# Grant ADF access to Key Vault
echo -e "${YELLOW}Granting Data Factory access to Key Vault...${NC}"
az keyvault set-policy \
    --name "$KEY_VAULT_NAME" \
    --object-id "$ADF_PRINCIPAL_ID" \
    --secret-permissions get list

# Grant ADF access to Storage Account
echo -e "${YELLOW}Granting Data Factory access to Storage Account...${NC}"
az role assignment create \
    --assignee "$ADF_PRINCIPAL_ID" \
    --role "Storage Blob Data Contributor" \
    --scope "/subscriptions/$(az account show --query id -o tsv)/resourceGroups/$RESOURCE_GROUP_NAME/providers/Microsoft.Storage/storageAccounts/$STORAGE_ACCOUNT_NAME"

echo -e "${GREEN}Deployment completed successfully!${NC}"
echo -e "${YELLOW}Next steps:${NC}"
echo "1. Update the API endpoint URL in linkedservices/WebApiLinkedService.json"
echo "2. Add API credentials to Key Vault:"
echo "   - api-username"
echo "   - api-password (if using basic auth)"
echo "3. Import the ADF components using Azure Portal or Azure CLI"
echo "4. Test the pipeline"

echo -e "${GREEN}To import ADF components, you can use the Azure Portal or run:${NC}"
echo "az datafactory linked-service create --factory-name $DATA_FACTORY_NAME --resource-group $RESOURCE_GROUP_NAME --name WebApiLinkedService --properties @linkedservices/WebApiLinkedService.json"
