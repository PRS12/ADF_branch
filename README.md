# Azure Data Factory Web API Pipeline

This project contains Azure Data Factory (ADF) templates and configurations for creating a pipeline that retrieves data from a web API.

## Project Structure

```
.
├── arm-templates/           # ARM templates for ADF infrastructure
├── pipelines/              # ADF pipeline definitions
├── linkedservices/         # Linked service configurations
├── datasets/              # Dataset definitions
├── triggers/              # Pipeline triggers
└── scripts/               # Deployment and utility scripts
```

## Components

### 1. Infrastructure (ARM Templates)
- Data Factory resource
- Storage Account for staging/output
- Key Vault for secrets management

### 2. Linked Services
- **WebApiLinkedService**: Connection to external web API
- **StorageLinkedService**: Connection to Azure Storage for output

### 3. Datasets
- **WebApiDataset**: Source dataset from web API
- **StorageDataset**: Destination dataset in Azure Storage

### 4. Pipeline
- **WebApiToPipelineData**: Main pipeline that copies data from web API to storage

## Deployment

1. Deploy infrastructure using ARM templates
2. Import ADF components (linked services, datasets, pipelines)
3. Configure API endpoints and authentication
4. Test and schedule the pipeline

## Configuration

Update the following before deployment:
- API endpoint URL in `linkedservices/WebApiLinkedService.json`
- Storage account details in `linkedservices/StorageLinkedService.json`
- Authentication settings as needed
