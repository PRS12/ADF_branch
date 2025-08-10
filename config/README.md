# Web API Configuration Examples

This folder contains example configurations for different types of web APIs and authentication methods.

## Authentication Types

### 1. Basic Authentication
```json
{
  "authenticationType": "Basic",
  "userName": "your-username",
  "password": "your-password"
}
```

### 2. API Key Authentication
```json
{
  "authenticationType": "Anonymous",
  "additionalHeaders": {
    "X-API-Key": "your-api-key",
    "Content-Type": "application/json"
  }
}
```

### 3. Bearer Token Authentication
```json
{
  "authenticationType": "Anonymous",
  "additionalHeaders": {
    "Authorization": "Bearer your-token",
    "Content-Type": "application/json"
  }
}
```

### 4. OAuth 2.0
```json
{
  "authenticationType": "Anonymous",
  "additionalHeaders": {
    "Authorization": "Bearer {oauth_token}",
    "Content-Type": "application/json"
  }
}
```

## Common API Endpoints

### REST API with JSON Response
- **URL Pattern**: `https://api.example.com/v1/data`
- **Method**: GET
- **Response Format**: JSON

### Paginated API
- **URL Pattern**: `https://api.example.com/v1/data?page={page}&limit={limit}`
- **Method**: GET
- **Pagination**: Query parameters

### Date Range API
- **URL Pattern**: `https://api.example.com/v1/data?from={start_date}&to={end_date}`
- **Method**: GET
- **Date Format**: ISO 8601 (YYYY-MM-DD)

## Configuration Steps

1. **Update Linked Service**: Modify `linkedservices/WebApiLinkedService.json`
   - Change the `url` property to your API endpoint
   - Update authentication settings

2. **Update Dataset**: Modify `datasets/WebApiDataset.json`
   - Set the correct `relativeUrl`
   - Configure any query parameters

3. **Store Secrets**: Add credentials to Azure Key Vault
   - API keys, usernames, passwords
   - OAuth tokens (if applicable)

4. **Test Connection**: Use ADF's test connection feature to verify the setup
