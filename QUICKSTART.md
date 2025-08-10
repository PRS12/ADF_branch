# Azure Data Factory Web API Pipeline - Quick Start

This guide will help you quickly set up and test the ADF pipeline with a sample API.

## Prerequisites

- Azure subscription
- Azure CLI installed
- Appropriate permissions to create resources

## Quick Setup (Using JSONPlaceholder API)

For testing purposes, we'll use the free JSONPlaceholder API which doesn't require authentication.

### Step 1: Deploy Infrastructure

1. Open terminal in the project directory
2. Make the deployment script executable:
   ```bash
   chmod +x scripts/deploy.sh
   ```
3. Edit the script to set your subscription ID (optional)
4. Run the deployment:
   ```bash
   ./scripts/deploy.sh
   ```

### Step 2: Configure for JSONPlaceholder API

Update the `linkedservices/WebApiLinkedService.json` to use JSONPlaceholder:

```json
{
    "name": "WebApiLinkedService",
    "type": "Microsoft.DataFactory/factories/linkedservices",
    "apiVersion": "2018-06-01",
    "properties": {
        "type": "HttpServer",
        "typeProperties": {
            "url": "https://jsonplaceholder.typicode.com",
            "enableServerCertificateValidation": true,
            "authenticationType": "Anonymous"
        }
    }
}
```

Update the `datasets/WebApiDataset.json`:

```json
{
    "typeProperties": {
        "relativeUrl": "/posts",
        "requestMethod": "GET"
    }
}
```

### Step 3: Import Components to ADF

1. Open Azure Portal
2. Navigate to your Data Factory
3. Open Data Factory Studio
4. Import the components:
   - Linked Services
   - Datasets  
   - Pipelines
   - Triggers (optional)

### Step 4: Test the Pipeline

1. In ADF Studio, go to the pipeline
2. Click "Debug" to test the pipeline
3. Monitor the execution
4. Check the output in your storage account

## Expected Output

The pipeline will:
1. Connect to JSONPlaceholder API
2. Fetch posts data (`/posts` endpoint)
3. Store the JSON response in Azure Storage
4. Create a folder structure: `webapi/yyyy/MM/dd/api-data-{timestamp}.json`

## Monitoring

- Use ADF Monitor to view pipeline runs
- Check Activity details for copy metrics
- View output files in Storage Account

## Next Steps

1. Replace JSONPlaceholder with your actual API
2. Configure proper authentication
3. Set up scheduling triggers
4. Add data transformation if needed
5. Configure alerts and monitoring

## Troubleshooting

### Common Issues:

1. **Authentication Failed**: Check API credentials in Key Vault
2. **Network Connectivity**: Verify firewall settings
3. **Data Format Issues**: Check API response format matches dataset schema
4. **Permissions**: Ensure ADF has proper access to storage and Key Vault

### Logs Location:
- ADF Monitor → Pipeline Runs → Activity Details
- Storage Account → Insights → Logs
