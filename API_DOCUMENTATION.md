# 📚 API Documentation - Document Comparison Tool

Complete API reference for the Document Comparison Tool. Interactive documentation is also available at `http://localhost:5000/docs` (Swagger UI).

## Table of Contents

1. [Overview](#overview)
2. [Authentication](#authentication)
3. [Base URL](#base-url)
4. [Endpoints](#endpoints)
5. [Request/Response Formats](#requestresponse-formats)
6. [Error Handling](#error-handling)
7. [Code Examples](#code-examples)
8. [Webhooks](#webhooks)
9. [Rate Limiting](#rate-limiting)
10. [Troubleshooting](#troubleshooting)

---

## Overview

The Document Comparison API provides endpoints to:
- Upload and manage documents
- Compare document versions
- Retrieve comparison results
- Export reports and findings

### API Features
- ✅ RESTful architecture
- ✅ JSON request/response format
- ✅ Swagger/OpenAPI documentation
- ✅ Comprehensive error handling
- ✅ File streaming support
- ✅ Async comparison processing

### Technology Stack
- **Framework**: FastAPI
- **Server**: Uvicorn
- **Port**: 5000 (default)
- **Documentation**: Swagger UI, ReDoc

---

## Authentication

### Current Implementation
The current version operates in **open mode** with no authentication. All endpoints are publicly accessible.

### Future: JWT Authentication
Authentication will be added in a future release:

```bash
Authorization: Bearer <jwt_token>
```

### API Key Support (Planned)
```bash
X-API-Key: your_api_key_here
```

---

## Base URL

```
http://localhost:5000
```

### Production URL (Example)
```
https://doccompare.yourdomain.com
```

---

## Endpoints

### 1. Health Check

**Endpoint:** `GET /health`

**Description:** Check if the API is running and ready.

**Request:**
```bash
curl http://localhost:5000/health
```

**Response (200 OK):**
```json
{
  "status": "ok",
  "version": "1.0.0",
  "timestamp": "2024-02-09T10:30:45.123Z",
  "environment": "development"
}
```

**Use Cases:**
- Health checks for load balancers
- Monitoring and uptime tracking
- Deployment verification

---

### 2. Upload Document

**Endpoint:** `POST /api/documents/upload`

**Description:** Upload a document for comparison. Supports PDF, DOCX, and TXT formats.

**Request Headers:**
```
Content-Type: multipart/form-data
```

**Request Parameters:**
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
**Request Parameters (multipart/form-data):**
| Parameter | Type | Required | Description |
|-----------|------|----------|--------------|
| `file` | File | Yes | Document file (PDF, DOCX, TXT) |
| `name` | String | Yes | Display name for the document |
| `version` | String | Yes | Version label (e.g. "v1", "2024-01") |
| `versionType` | String | Yes | Version type: `original` or `updated` |
| `documentType` | String | Yes | File format: `pdf`, `docx`, `txt` |
| `uploadedBy` | String | Yes | Identifier of the uploader |

**Request Example (cURL):**
```bash
curl -X POST http://localhost:5000/api/documents/upload \
  -F "file=@document.pdf" \
  -F "name=My Document" \
  -F "version=v1" \
  -F "versionType=original" \
  -F "documentType=pdf" \
  -F "uploadedBy=user@example.com"
```

**Request Example (Python):**
```python
import requests

with open('document.pdf', 'rb') as f:
    response = requests.post(
        'http://localhost:5000/api/documents/upload',
        files={'file': f},
        data={
            'name': 'My Document',
            'version': 'v1',
            'versionType': 'original',
            'documentType': 'pdf',
            'uploadedBy': 'user@example.com'
        }
    )
    print(response.json())
```

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "id": "507f1f77bcf86cd799439011",
    "name": "My Document",
    "versionType": "original",
    "documentType": "pdf",
    "storageLocation": "documents/507f.../document.pdf",
    "fileSize": 2048576,
    "status": "completed",
    "uploadedBy": "user@example.com"
  }
}
```

**Response Fields:**
| Field | Type | Description |
|-------|------|-------------|
| `document_id` | String | Unique identifier for the uploaded document |
| `filename` | String | Original filename |
| `file_size` | Integer | File size in bytes |
| `file_size_mb` | Float | File size in megabytes |
| `document_type` | String | Type of document (pdf, docx, txt) |
| `pages` | Integer | Number of pages (PDF documents) |
| `upload_date` | DateTime | ISO 8601 timestamp |
| `status` | String | Upload status (uploaded, processing, ready) |
| `extraction_status` | String | Text extraction status |

**Error Responses:**

**400 Bad Request** - File size exceeds limit:
```json
{
  "error": "FILE_SIZE_EXCEEDED",
  "message": "File size exceeds 50MB limit",
  "max_size_mb": 50,
  "provided_size_mb": 75.5
}
```

**415 Unsupported Media Type** - Invalid file format:
```json
{
  "error": "UNSUPPORTED_FORMAT",
  "message": "File format not supported. Supported: PDF, DOCX, TXT",
  "provided_format": "xlsx",
  "supported_formats": ["pdf", "docx", "txt"]
}
```

**429 Too Many Requests** - Rate limit exceeded:
```json
{
  "error": "RATE_LIMIT_EXCEEDED",
  "message": "Too many upload requests",
  "retry_after_seconds": 60
}
```

---

### 3. Get Document

**Endpoint:** `GET /api/documents/{document_id}`

**Description:** Retrieve metadata and information about an uploaded document.

**Path Parameters:**
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `document_id` | String | Yes | Unique document ID from upload response |

**Request Example:**
```bash
curl http://localhost:5000/api/documents/507f1f77bcf86cd799439011
```

**Response (200 OK):**
```json
{
  "document_id": "507f1f77bcf86cd799439011",
  "filename": "document.pdf",
  "file_size_mb": 2.05,
  "document_type": "pdf",
  "pages": 10,
  "upload_date": "2024-02-09T10:30:45.123Z",
  "status": "ready",
  "extraction_status": "completed",
  "text_content_preview": "This document contains information about...",
  "extracted_text_length": 15420
}
```

**Response (404 Not Found):**
```json
{
  "error": "DOCUMENT_NOT_FOUND",
  "message": "Document with ID 507f1f77bcf86cd799439011 not found"
}
```

---

### 4. Delete Document

**Endpoint:** `DELETE /api/documents/{document_id}`

**Description:** Delete an uploaded document and free up storage.

**Path Parameters:**
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `document_id` | String | Yes | Unique document ID |

**Request Example:**
```bash
curl -X DELETE http://localhost:5000/api/documents/507f1f77bcf86cd799439011
```

**Response (200 OK):**
```json
{
  "message": "Document deleted successfully",
  "document_id": "507f1f77bcf86cd799439011",
  "deleted_date": "2024-02-09T10:35:22.456Z"
}
```

**Response (404 Not Found):**
```json
{
  "error": "DOCUMENT_NOT_FOUND",
  "message": "Document with ID 507f1f77bcf86cd799439011 not found"
}
```

---

### 5. Compare Documents

**Endpoint:** `POST /api/comparisons`

**Description:** Start a comparison between two uploaded documents.

**Request Headers:**
```
Content-Type: application/json
```

**Request Body:**
```json
{
  "sourceDocumentId": "507f1f77bcf86cd799439011",
  "targetDocumentId": "507f1f77bcf86cd799439012"
}
```

**Request Parameters:**
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `sourceDocumentId` | String | Yes | ID of the source (original) document |
| `targetDocumentId` | String | Yes | ID of the target (updated) document |

**Request Example (cURL):**
```bash
curl -X POST http://localhost:5000/api/comparisons \
  -H "Content-Type: application/json" \
  -d '{
    "sourceDocumentId": "507f1f77bcf86cd799439011",
    "targetDocumentId": "507f1f77bcf86cd799439012"
  }'
```

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "jobId": "cmp_507f1f77bcf86cd799439013",
    "status": "processing"
  }
}
```

**Response (400 Bad Request):**
```json
{
  "error": "INVALID_REQUEST",
  "message": "document_1_id and document_2_id are required",
  "details": {
    "missing_fields": ["document_2_id"]
  }
}
```

**Response (422 Unprocessable Entity):**
```json
{
  "error": "INVALID_SIMILARITY_THRESHOLD",
  "message": "similarity_threshold must be between 0.0 and 1.0",
  "provided_value": 1.5
}
```

---

### 6. Get Comparison Status

**Endpoint:** `GET /api/comparisons/{job_id}/status`

**Description:** Check the status of an ongoing or completed comparison.

**Path Parameters:**
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `job_id` | String | Yes | Unique job ID returned from the compare endpoint |

**Request Example:**
```bash
curl http://localhost:5000/api/comparisons/cmp_507f1f77bcf86cd799439013/status
```

**Response (200 OK) - Processing:**
```json
{
  "success": true,
  "data": {
    "jobId": "cmp_507f1f77bcf86cd799439013",
    "status": "processing",
    "progress": 65,
    "error": null
  }
}
```

**Response (200 OK) - Completed:**
```json
{
  "success": true,
  "data": {
    "jobId": "cmp_507f1f77bcf86cd799439013",
    "status": "completed",
    "progress": 100,
    "error": null
  }
}
```

**Response (404 Not Found):**
```json
{
  "detail": "Job not found"
}
```

---

### 7. Get Comparison Results

**Endpoint:** `GET /api/comparisons/{job_id}/results`

**Description:** Get detailed comparison results including all identified changes.

**Path Parameters:**
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `job_id` | String | Yes | Unique job ID from the compare endpoint |

**Request Example:**
```bash
curl "http://localhost:5000/api/comparisons/cmp_507f1f77bcf86cd799439013/results?risk_level=high&limit=20"
```

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "jobId": "cmp_507f1f77bcf86cd799439013",
    "changes": [
      {
        "id": "chg_001",
        "changeType": "MODIFIED",
        "section": "Executive Summary",
        "baseText": "The project will cost $100,000",
        "targetText": "The project will cost $250,000",
        "similarityScore": 0.85,
        "explanation": {
          "riskLevel": "HIGH",
          "summary": "Cost increase of 150% - significant budget impact",
          "impactAreas": ["Financial forecasting", "Budget management"],
          "recommendations": "Review budget and update financial forecasts."
        }
      },
      {
        "id": "chg_002",
        "changeType": "ADDED",
        "section": "Legal Terms",
        "baseText": null,
        "targetText": "The company is not liable for any damages exceeding $1 million",
        "similarityScore": null,
        "explanation": {
          "riskLevel": "HIGH",
          "summary": "New liability clause added - legal risk",
          "impactAreas": ["Legal obligations", "Contract law"],
          "recommendations": "Consult legal counsel before accepting."
        }
      }
    ],
    "summary": {
      "totalChanges": 47,
      "addedCount": 12,
      "modifiedCount": 27,
      "removedCount": 8,
      "highRiskChanges": 5
    }
  }
}
```

**Response Fields (per change):**
| Field | Type | Description |
|-------|------|-------------|
| `id` | String | Unique change identifier |
| `changeType` | String | Change type: `ADDED`, `REMOVED`, `MODIFIED` |
| `section` | String | Section of the document where change was found |
| `baseText` | String | Text in source document (null for additions) |
| `targetText` | String | Text in target document (null for removals) |
| `similarityScore` | Float | Similarity score (0.0-1.0); null for additions/removals |
| `explanation.riskLevel` | String | Risk level: `HIGH`, `MEDIUM`, `LOW` |
| `explanation.summary` | String | AI-generated summary of change impact |
| `explanation.impactAreas` | Array | Business areas affected by the change |
| `explanation.recommendations` | String | AI-generated recommended actions |

---

### 8. Export Comparison Report

**Endpoint:** `GET /api/comparisons/{comparison_id}/export`

**Description:** Export comparison results as PDF or DOCX report.

**Path Parameters:**
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `comparison_id` | String | Yes | Unique comparison ID |

**Query Parameters:**
| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `format` | String | pdf | Export format: pdf, docx, json |
| `include_risk_analysis` | Boolean | true | Include risk assessment section |
| `include_statistics` | Boolean | true | Include change statistics |
| `include_full_text` | Boolean | false | Include full document text (increases file size) |

**Request Example:**
```bash
curl -X GET "http://localhost:5000/api/comparisons/cmp_507f1f77bcf86cd799439013/export?format=pdf" \
  -o comparison_report.pdf
```

**Response (200 OK):**
```
[Binary PDF/DOCX content]

Headers:
Content-Type: application/pdf
Content-Disposition: attachment; filename="comparison_cmp_507f1f77bcf86cd799439013.pdf"
Content-Length: 256789
```

**Response (404 Not Found):**
```json
{
  "error": "COMPARISON_NOT_FOUND",
  "message": "Comparison with ID cmp_507f1f77bcf86cd799439013 not found"
}
```

**Response (400 Bad Request):**
```json
{
  "error": "INVALID_FORMAT",
  "message": "Export format not supported. Supported: pdf, docx, json",
  "provided_format": "xlsx"
}
```

---

### 9. List Recent Comparisons

**Endpoint:** `GET /api/comparisons`

**Description:** Get a list of recent comparisons with pagination.

**Query Parameters:**
| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `limit` | Integer | 20 | Number of results per page |
| `offset` | Integer | 0 | Pagination offset |
| `status` | String | all | Filter by: all, processing, completed, failed |
| `sort_by` | String | created | Sort by: created, completed, similarity |
| `order` | String | desc | Sort order: asc, desc |

**Request Example:**
```bash
curl "http://localhost:5000/api/comparisons?limit=10&status=completed&sort_by=created&order=desc"
```

**Response (200 OK):**
```json
{
  "comparisons": [
    {
      "comparison_id": "cmp_507f1f77bcf86cd799439013",
      "status": "completed",
      "document_1_filename": "contract_v1.pdf",
      "document_2_filename": "contract_v2.pdf",
      "created_at": "2024-02-09T10:40:00.000Z"
    },
    {
      "id": "507f1f77bcf86cd799439014",
      "status": "completed",
      "name": "proposal_v2.docx",
      "versionType": "updated",
      "created_at": "2024-02-09T09:30:00.000Z"
    }
  ]
}
```

---

## Request/Response Formats

### JSON Request Format

All POST requests use JSON with proper headers:

```bash
curl -X POST http://localhost:5000/api/comparisons \
  -H "Content-Type: application/json" \
  -d '{
    "sourceDocumentId": "id1",
    "targetDocumentId": "id2"
  }'
```

### File Upload Format

Use multipart/form-data for file uploads:

```bash
curl -X POST http://localhost:5000/api/documents/upload \
  -F "file=@document.pdf" \
  -F "name=My Document" \
  -F "version=v1" \
  -F "versionType=original" \
  -F "documentType=pdf" \
  -F "uploadedBy=user@example.com"
```

### Pagination

List endpoints support pagination:

```json
{
  "items": [],
  "pagination": {
    "limit": 20,
    "offset": 0,
    "total": 100,
    "has_more": true
  }
}
```

**Pagination Example:**
```bash
# Page 1
curl "http://localhost:5000/api/comparisons?limit=20&offset=0"

# Page 2
curl "http://localhost:5000/api/comparisons?limit=20&offset=20"

# Page 3
curl "http://localhost:5000/api/comparisons?limit=20&offset=40"
```

---

## Error Handling

### Standard Error Response Format

```json
{
  "error": "ERROR_CODE",
  "message": "Human-readable error message",
  "status_code": 400,
  "timestamp": "2024-02-09T10:45:30.000Z",
  "request_id": "req_507f1f77bcf86cd799439011",
  "details": {
    "field": "additional context"
  }
}
```

### HTTP Status Codes

| Code | Status | Description |
|------|--------|-------------|
| 200 | OK | Request successful |
| 202 | Accepted | Async operation accepted |
| 400 | Bad Request | Invalid request parameters |
| 404 | Not Found | Resource not found |
| 413 | Payload Too Large | File size exceeds limit |
| 415 | Unsupported Media Type | Invalid file format |
| 422 | Unprocessable Entity | Invalid data format |
| 429 | Too Many Requests | Rate limit exceeded |
| 500 | Internal Server Error | Server error |
| 503 | Service Unavailable | Service temporarily down |

### Common Error Codes

| Error Code | HTTP Code | Description |
|------------|-----------|-------------|
| `INVALID_REQUEST` | 400 | Missing or invalid request parameters |
| `FILE_SIZE_EXCEEDED` | 413 | Uploaded file exceeds size limit |
| `UNSUPPORTED_FORMAT` | 415 | File format not supported |
| `DOCUMENT_NOT_FOUND` | 404 | Document ID doesn't exist |
| `COMPARISON_NOT_FOUND` | 404 | Comparison ID doesn't exist |
| `INVALID_SIMILARITY_THRESHOLD` | 422 | Threshold value out of range |
| `RATE_LIMIT_EXCEEDED` | 429 | Too many requests |
| `AZURE_OPENAI_ERROR` | 500 | Azure OpenAI service error |
| `DATABASE_ERROR` | 500 | Database operation failed |
| `FILE_PROCESSING_ERROR` | 500 | Error processing document |

---

## Code Examples

### Python

**Upload Document:**
```python
import requests

url = "http://localhost:5000/api/documents/upload"

with open("document.pdf", "rb") as f:
    files = {"file": f}
    response = requests.post(url, files=files)
    
document_id = response.json()["document_id"]
print(f"Document uploaded: {document_id}")
```

**Compare Documents:**
```python
import requests
import time

url = "http://localhost:5000/api/comparisons"

payload = {
    "sourceDocumentId": "doc_id_1",
    "targetDocumentId": "doc_id_2"
}

response = requests.post(url, json=payload)
comparison_id = response.json()["data"]["jobId"]

# Poll for results
while True:
    status_response = requests.get(
        f"http://localhost:5000/api/comparisons/{comparison_id}/status"
    )
    status = status_response.json()["data"]["status"]
    
    if status == "completed":
        print("Comparison completed!")
        results = requests.get(f"http://localhost:5000/api/comparisons/{comparison_id}/results")
        print(results.json()["data"]["summary"])
        break
    elif status == "failed":
        print("Comparison failed!")
        break
    
    time.sleep(2)
```

**Get Comparison Results:**
```python
import requests

comparison_id = "cmp_507f1f77bcf86cd799439013"
url = f"http://localhost:5000/api/comparisons/{comparison_id}/results"

response = requests.get(url)
results = response.json()

for change in results["data"]["changes"]:
    explanation = change.get("explanation", {})
    risk = explanation.get("riskLevel", "N/A")
    print(f"[{risk}] {change['changeType']}")
    print(f"Base:   {str(change.get('baseText') or '')[:50]}...")
    print(f"Target: {str(change.get('targetText') or '')[:50]}...")
    print()
```

### JavaScript/Node.js

**Upload Document:**
```javascript
const FormData = require('form-data');
const fs = require('fs');
const axios = require('axios');

async function uploadDocument(filePath) {
  const form = new FormData();
  form.append('file', fs.createReadStream(filePath));
  
  try {
    const response = await axios.post(
      'http://localhost:5000/api/documents/upload',
      form,
      { headers: form.getHeaders() }
    );
    
    console.log('Document uploaded:', response.data.document_id);
    return response.data.document_id;
  } catch (error) {
    console.error('Upload failed:', error.response.data);
  }
}

uploadDocument('document.pdf');
```

**Compare Documents:**
```javascript
const axios = require('axios');

async function compareDocuments(doc1Id, doc2Id) {
  try {
    // Start comparison
    const response = await axios.post(
      'http://localhost:5000/api/comparisons/compare',
      {
        sourceDocumentId: doc1Id,
        targetDocumentId: doc2Id
      }
    );
    
    const comparisonId = response.data.data.jobId;
    console.log('Comparison started:', comparisonId);
    
    // Poll for results
    let isComplete = false;
    while (!isComplete) {
      const statusResponse = await axios.get(
        `http://localhost:5000/api/comparisons/${comparisonId}/status`
      );
      
      const status = statusResponse.data.data.status;
      console.log('Status:', status);
      
      if (status === 'completed') {
        isComplete = true;
        const results = await axios.get(`http://localhost:5000/api/comparisons/${comparisonId}/results`);
        console.log('Summary:', results.data.data.summary);
      } else if (status === 'failed') {
        throw new Error('Comparison failed');
      }
      
      // Wait 2 seconds before next poll
      await new Promise(resolve => setTimeout(resolve, 2000));
    }
  } catch (error) {
    console.error('Error:', error.message);
  }
}
```

### cURL

**Upload Document:**
```bash
curl -X POST http://localhost:5000/api/documents/upload \
  -F "file=@document.pdf" \
  -F "name=My Document" \
  -F "version=v1" \
  -F "versionType=original" \
  -F "documentType=pdf" \
  -F "uploadedBy=user@example.com"
```

**Compare Documents:**
```bash
curl -X POST http://localhost:5000/api/comparisons \
  -H "Content-Type: application/json" \
  -d '{
    "sourceDocumentId": "507f1f77bcf86cd799439011",
    "targetDocumentId": "507f1f77bcf86cd799439012"
  }'
```

**Get Comparison Status:**
```bash
curl "http://localhost:5000/api/comparisons/cmp_507f1f77bcf86cd799439013/status"
```

**Get Comparison Results:**
```bash
curl "http://localhost:5000/api/comparisons/cmp_507f1f77bcf86cd799439013/results"
```

---

## Webhooks

Webhook support is planned for future releases.

**Planned Events:**
- `comparison.started` - Comparison processing started
- `comparison.completed` - Comparison completed
- `comparison.failed` - Comparison failed
- `document.uploaded` - Document successfully uploaded
- `document.failed` - Document upload failed

**Example Webhook Payload (Future):**
```json
{
  "event": "comparison.completed",
  "timestamp": "2024-02-09T10:42:15.000Z",
  "data": {
    "comparison_id": "cmp_507f1f77bcf86cd799439013",
    "similarity_percentage": 82.5,
    "total_changes": 47
  }
}
```

---

## Rate Limiting

### Current Implementation
No rate limiting in development mode. Production deployments should implement:
- 100 uploads per hour per IP
- 50 comparisons per hour per IP
- 1000 API requests per hour per IP

### Rate Limit Headers

```
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 87
X-RateLimit-Reset: 1707470400
```

### Handling Rate Limits

```python
import requests
import time

response = requests.post(url, json=data)

if response.status_code == 429:
    retry_after = int(response.headers.get('Retry-After', 60))
    print(f"Rate limited. Retry after {retry_after} seconds")
    time.sleep(retry_after)
    # Retry request
```

---

## Troubleshooting

### Common API Issues

#### Issue: "AZURE_OPENAI_ERROR"
**Solution:**
1. Verify Azure OpenAI credentials in `.env`
2. Check API quota in Azure Portal
3. Verify deployment name matches exactly (case-sensitive)
4. Check endpoint format: `https://resource.openai.azure.com/`
5. **For gpt-5-mini:** Ensure token limit is sufficient (automatically set to 2000)

#### Issue: "DeploymentNotFound" 
**Cause:** The deployment name in `.env` doesn't match your Azure OpenAI deployment.
**Solution:**
1. Go to Azure Portal → OpenAI Resource → Model deployments
2. Copy the exact deployment name (e.g., `gpt-5-mini`, not `gpt5-mini`)
3. Update `AZURE_OPENAI_DEPLOYMENT_NAME` in `.env`
4. Restart the application

#### Issue: Empty AI responses or fallback summaries
**Cause:** Reasoning models require higher token limits.
**Solution:** Already fixed! Application uses `max_completion_tokens=2000` automatically.

**Symptoms:**
- Response: `{"summary": "", "riskLevel": "MEDIUM", "recommendations": "Review this change carefully"}`
- Finish reason: `length`

**Fixed by:** Setting `max_completion_tokens=2000` in `openai_service.py`

#### Issue: "FILE_PROCESSING_ERROR"
**Solution:**
1. Ensure file is not corrupted
2. Try uploading a different file
3. Check file format is supported (PDF, DOCX, TXT)
4. Verify file is readable and not password-protected

#### Issue: "COMPARISON_NOT_FOUND"
**Solution:**
1. Verify comparison ID is correct
2. Check comparison hasn't expired (30-day retention)
3. Ensure both documents are still available
4. Check comparison status first

#### Issue: "REQUEST TIMEOUT"
**Solution:**
1. Check network connection
2. Increase client timeout for large files
3. Monitor server load
4. Check Azure OpenAI service status

### Testing the API

**Health Check:**
```bash
curl http://localhost:5000/health
```

**API Documentation (Swagger UI):**
```
http://localhost:5000/docs
```

**Alternative Documentation (ReDoc):**
```
http://localhost:5000/redoc
```

---

## API Changelog

### Version 1.0.0 (Current)
- ✅ Document upload endpoint
- ✅ Document comparison endpoint
- ✅ Results retrieval with filtering
- ✅ Report export (PDF, DOCX, JSON)
- ✅ Risk assessment analysis
- ✅ Interactive API documentation

### Upcoming Features
- 🔜 JWT authentication
- 🔜 Webhook support
- 🔜 Batch operations
- 🔜 More export formats (Excel, CSV)
- 🔜 Change tracking and history
- 🔜 API rate limiting
- 🔜 WebSocket for real-time updates

---

## Support

- **Interactive Docs:** http://localhost:5000/docs
- **Swagger UI:** http://localhost:5000/docs
- **ReDoc:** http://localhost:5000/redoc
- **Configuration:** See [CONFIGURATION_GUIDE.md](CONFIGURATION_GUIDE.md)
- **Quick Start:** See [QUICK_START_GUIDE.md](QUICK_START_GUIDE.md)

---

**Last Updated:** February 2026
