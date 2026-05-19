# ⚙️ Configuration Guide - Document Comparison Tool

Complete guide to configuring the Document Comparison Tool for your environment.

## Table of Contents

1. [Environment Variables](#environment-variables)
2. [Azure OpenAI Setup](#azure-openai-setup)
3. [Application Settings](#application-settings)
4. [Database Configuration](#database-configuration)
5. [File Upload Settings](#file-upload-settings)
6. [Performance Tuning](#performance-tuning)
7. [Security Configuration](#security-configuration)
8. [Advanced Configuration](#advanced-configuration)
9. [Troubleshooting](#troubleshooting)

---

## Environment Variables

### Location
Create a `.env` file in the project root directory (same level as `START.ps1`):

```
Document Comparison/
├── .env                    ← Create this file
├── .env.example
├── START.ps1
└── python-backend/
```

### How to Create .env File

**Windows (PowerShell):**
```powershell
Copy-Item .env.example .env
```

**Linux/Mac:**
```bash
cp .env.example .env
```

Then edit `.env` with your text editor (VS Code, Notepad, etc.)

---

## Azure OpenAI Setup

### Required Azure OpenAI Configuration

```env
# Azure OpenAI API Credentials (REQUIRED)
AZURE_OPENAI_API_KEY=your_api_key_here
AZURE_OPENAI_ENDPOINT=https://your-resource.openai.azure.com/
AZURE_OPENAI_DEPLOYMENT_NAME=gpt-5-mini
AZURE_OPENAI_API_VERSION=2024-02-15-preview

# Optional: Embedding Model (not currently used)
AZURE_OPENAI_EMBEDDING_DEPLOYMENT=text-embedding-ada-002
```

### Supported Models

**Recommended:** `gpt-5-mini` (Reasoning model with enhanced analysis)

**Also Supported:**
- `gpt-4o` - Latest GPT-4 Omni model
- `gpt-4o-mini` - Smaller, faster GPT-4 Omni
- `gpt-4` - Standard GPT-4
- `gpt-4-turbo` - Faster GPT-4 variant
- `gpt-35-turbo` - GPT-3.5 Turbo

**Important Note:** Reasoning models like `gpt-5-mini` require higher token limits (automatically configured to 2000 tokens) to produce complete analysis. Standard models work with default settings.

### How to Find Your Azure OpenAI Credentials

#### Step 1: Open Azure Portal
1. Go to [portal.azure.com](https://portal.azure.com)
2. Sign in with your credentials

#### Step 2: Locate Your OpenAI Resource
1. Search for "OpenAI" in the search bar
2. Click on your OpenAI resource
3. Note the **Resource name** (e.g., `my-openai-resource`)

#### Step 3: Get API Key and Endpoint
1. Go to **"Keys and Endpoint"** in the left sidebar
2. Copy **Key 1** or **Key 2** → `AZURE_OPENAI_API_KEY`
3. Copy **Endpoint** → `AZURE_OPENAI_ENDPOINT`

#### Step 4: Check Deployment Name
1. Go to **"Model deployments"** (or "Deployments")
2. Look for your GPT-4 deployment (e.g., `gpt-4-deployment`)
3. Copy the deployment name → `AZURE_OPENAI_DEPLOYMENT_NAME`

#### Step 5: Verify API Version
- Keep `AZURE_OPENAI_API_VERSION=2024-02-15-preview` (recommended)
- Or check [Azure OpenAI API versions](https://learn.microsoft.com/en-us/azure/ai-services/openai/reference) for latest

### Example Configuration
```env
AZURE_OPENAI_API_KEY=YOUR_AZURE_OPENAI_API_KEY_HERE
AZURE_OPENAI_ENDPOINT=https://accelerator-ana.openai.azure.com/
AZURE_OPENAI_DEPLOYMENT_NAME=gpt-5-mini
AZURE_OPENAI_API_VERSION=2024-02-15-preview
AZURE_OPENAI_EMBEDDING_DEPLOYMENT=text-embedding-ada-002
```

**Note:** The embedding deployment is optional and not currently used in document comparison logic.

---

## Application Settings

### Basic Application Configuration

```env
# Application Name (optional)
APP_NAME=Document Comparison Agent

# Environment (development or production)
ENVIRONMENT=development

# Application Port
PORT=5000
```

### Default Values
- `APP_NAME`: "Document Comparison Agent"
- `ENVIRONMENT`: "development"
- `PORT`: 5000 (change if port is already in use)

### Changing the Port
If port 5000 is already in use:

**Windows:**
```powershell
$env:PORT = 8000
.\START.ps1
```

**Linux/Mac:**
```bash
export PORT=8000
cd python-backend && python main.py
```

Then access the app at `http://localhost:8000`

---

## Database Configuration

### SQLite Database (Default)

The application uses **SQLite** by default. No configuration needed!

```env
DATABASE_URL=sqlite:///./data/doccompare.db
```

**Database Location:**
```
Document Comparison/
└── python-backend/
    └── data/
        └── doccompare.db      ← SQLite database file
```

### Database Features
- ✅ Automatic initialization on first run
- ✅ Document upload history tracking
- ✅ Comparison results storage
- ✅ User session management (future)

### View Database Contents (Optional)

**Using SQLite CLI:**
```bash
sqlite3 ./data/doccompare.db
sqlite> .tables
sqlite> SELECT COUNT(*) FROM documents;
sqlite> .quit
```

**Using Python:**
```python
import sqlite3
conn = sqlite3.connect('./data/doccompare.db')
cursor = conn.cursor()
cursor.execute('SELECT COUNT(*) FROM documents')
print(cursor.fetchone())
conn.close()
```

---

## File Upload Settings

### Maximum File Size Configuration

```env
# Maximum file size for uploads (in MB)
MAX_FILE_SIZE_MB=50
```

### Common File Size Limits

| Setting | Limit | Use Case |
|---------|-------|----------|
| `10` | 10 MB | Small documents, quick testing |
| `50` | 50 MB | Most documents (DEFAULT) |
| `100` | 100 MB | Large documents, comprehensive reports |
| `500` | 500 MB | Enterprise large files |

### Examples

**For Quick Testing:**
```env
MAX_FILE_SIZE_MB=10
```

**For Enterprise Use:**
```env
MAX_FILE_SIZE_MB=200
```

### Supported File Formats
- ✅ **PDF** (.pdf)
- ✅ **Word Documents** (.docx, .doc)
- ✅ **Text Files** (.txt, .md)
- ⏳ **Excel** (planned enhancement)
- ⏳ **PowerPoint** (planned enhancement)

---

## Document Processing Settings

### Chunking Configuration

```env
# Text chunking for better analysis
CHUNK_SIZE=1000              # Words per chunk
CHUNK_OVERLAP=200            # Overlapping words between chunks
```

### Understanding Chunking

**CHUNK_SIZE**: Number of words in each text segment
- Lower values (500) = More detailed analysis, slower processing
- Higher values (2000) = Faster processing, less detail

**CHUNK_OVERLAP**: Words repeated between chunks for continuity
- Helps catch changes at chunk boundaries
- Recommended: 20% of CHUNK_SIZE

### Examples

**For Accuracy:**
```env
CHUNK_SIZE=1000
CHUNK_OVERLAP=200
```

**For Speed:**
```env
CHUNK_SIZE=2000
CHUNK_OVERLAP=400
```

---

## Comparison Settings

### Similarity Threshold

```env
# Similarity threshold for identifying related content (0.0 - 1.0)
SIMILARITY_THRESHOLD=0.75
```

### Understanding Similarity Threshold

- **0.75** (DEFAULT): Balanced - catches most relevant changes
- **0.85+**: Stricter - only very similar content compared
- **0.65-**: Loose - includes more comparisons, more noise

### Examples

**For Legal Documents (High Precision):**
```env
SIMILARITY_THRESHOLD=0.85
```

**For Contract Drafts (Catch Everything):**
```env
SIMILARITY_THRESHOLD=0.65
```

---

## Performance Tuning

### Optimize for Different Scenarios

#### Small Documents (< 5 MB)
```env
CHUNK_SIZE=500
CHUNK_OVERLAP=100
MAX_FILE_SIZE_MB=10
SIMILARITY_THRESHOLD=0.75
```

#### Medium Documents (5-50 MB)
```env
CHUNK_SIZE=1000
CHUNK_OVERLAP=200
MAX_FILE_SIZE_MB=50
SIMILARITY_THRESHOLD=0.75
```

#### Large Documents (> 50 MB)
```env
CHUNK_SIZE=2000
CHUNK_OVERLAP=400
MAX_FILE_SIZE_MB=200
SIMILARITY_THRESHOLD=0.80
```

### Memory Optimization
If running on low-memory systems:
```env
CHUNK_SIZE=500
CHUNK_OVERLAP=100
```

---

## Security Configuration

### API Key Security

⚠️ **IMPORTANT SECURITY RULES**

1. **Never commit `.env` file to Git:**
   ```
   # Add to .gitignore (already configured)
   .env
   .env.local
   ```

2. **Protect Your API Keys:**
   - Don't share `.env` file via email or chat
   - Don't post API keys in public forums
   - Rotate keys regularly

3. **Use Different Keys Per Environment:**
   ```env
   # Development
   AZURE_OPENAI_API_KEY=dev_key_...
   ```
   ```env
   # Production
   AZURE_OPENAI_API_KEY=prod_key_...
   ```

### Access Control

For production deployment, consider:
- Requiring authentication before document upload
- Implementing user role-based access
- Logging all document comparison activities
- Encryption at rest for stored documents

### File Security
- Uploaded files are stored in `storage/documents/` directory
- Each document has a unique UUID identifier
- Consider implementing:
  - Automatic cleanup of old documents
  - Virus scanning for uploaded files
  - Document encryption

---

## Advanced Configuration

### Storage Configuration

```env
# Local file storage path
STORAGE_PATH=./storage/documents

# Cleanup old documents (days)
DOCUMENT_RETENTION_DAYS=30
```

### Storage Notes

The current application uses local filesystem storage only. Files are written to the `storage/documents/` directory in the project.

### Logging Configuration
```env
# Log Level (DEBUG, INFO, WARNING, ERROR)
LOG_LEVEL=INFO

# Log File Path
LOG_FILE=./logs/app.log
```

---

## Complete Example Configuration

### Development Environment
```env
# Application
APP_NAME=Document Comparison Agent
ENVIRONMENT=development
PORT=5000

# Azure OpenAI
AZURE_OPENAI_API_KEY=your_dev_api_key
AZURE_OPENAI_ENDPOINT=https://your-dev-resource.openai.azure.com/
AZURE_OPENAI_DEPLOYMENT_NAME=gpt-4-dev
AZURE_OPENAI_API_VERSION=2024-02-15-preview
AZURE_OPENAI_EMBEDDING_DEPLOYMENT=text-embedding-ada-002

# Database
DATABASE_URL=sqlite:///./data/doccompare.db

# File Upload
MAX_FILE_SIZE_MB=50

# Processing
CHUNK_SIZE=1000
CHUNK_OVERLAP=200
SIMILARITY_THRESHOLD=0.75

# Logging
LOG_LEVEL=DEBUG
```

### Production Environment
```env
# Application
APP_NAME=Document Comparison Agent
ENVIRONMENT=production
PORT=5000

# Azure OpenAI
AZURE_OPENAI_API_KEY=your_prod_api_key
AZURE_OPENAI_ENDPOINT=https://your-prod-resource.openai.azure.com/
AZURE_OPENAI_DEPLOYMENT_NAME=gpt-4-prod
AZURE_OPENAI_API_VERSION=2024-02-15-preview
AZURE_OPENAI_EMBEDDING_DEPLOYMENT=text-embedding-ada-002

# Database
DATABASE_URL=sqlite:///./data/doccompare.db

# File Upload
MAX_FILE_SIZE_MB=100

# Processing
CHUNK_SIZE=1500
CHUNK_OVERLAP=300
SIMILARITY_THRESHOLD=0.80

# Logging
LOG_LEVEL=INFO
DOCUMENT_RETENTION_DAYS=30
```

---

## Troubleshooting

### Configuration Issues

#### Issue: "Missing required environment variable"
**Solution:**
1. Check `.env` file exists in project root
2. Verify all required variables are set:
   - `AZURE_OPENAI_API_KEY`
   - `AZURE_OPENAI_ENDPOINT`
   - `AZURE_OPENAI_DEPLOYMENT_NAME`
3. Restart the application after editing `.env`

#### Issue: "Invalid Azure OpenAI credentials"
**Solution:**
1. Verify API key is correct (copy from Azure Portal again)
2. Check endpoint URL format: `https://resource-name.openai.azure.com/`
3. Ensure deployment exists in Azure: Check "Model deployments"
4. Verify API key has sufficient quota

#### Issue: "DeploymentNotFound" error
**Cause:** Deployment name in `.env` doesn't match Azure.
**Solution:**
1. Go to Azure Portal → Your OpenAI Resource → "Model deployments"
2. Copy the exact **deployment name** (not model name)
3. Update `.env` with: `AZURE_OPENAI_DEPLOYMENT_NAME=exact-deployment-name`
4. Restart application

**Example:** If your deployment is called `gpt-5-mini`, use exactly that name, not `gpt-5` or `gpt5-mini`.

#### Issue: AI returns empty responses or "finish_reason: length"
**Cause:** Reasoning models (gpt-5-mini) consume tokens for internal reasoning.
**Solution:** Already fixed! The application automatically uses `max_completion_tokens=2000` which is sufficient for reasoning models.

**Technical Details:**
- Standard models: 500 tokens usually sufficient
- Reasoning models: Require 2000+ tokens (50+ for reasoning, rest for output)
- Application uses 2000 tokens by default (configured in `openai_service.py`)

#### Issue: "File size exceeds limit"
**Solution:**
Update `MAX_FILE_SIZE_MB` in `.env`:
```env
MAX_FILE_SIZE_MB=100
```
Then restart the application.

#### Issue: "Port 5000 already in use"
**Solution:**
Change port in `.env`:
```env
PORT=8000
```
Or find and stop the process using port 5000:

**Windows:**
```powershell
netstat -ano | findstr :5000
taskkill /PID <process_id> /F
```

**Linux/Mac:**
```bash
lsof -i :5000
kill -9 <process_id>
```

#### Issue: "Connection timeout to Azure OpenAI"
**Solution:**
1. Check internet connection
2. Verify Azure OpenAI endpoint is correct
3. Check Azure subscription is active and has quota
4. Temporarily disable firewall/proxy if applicable

### Configuration Validation

**Check Configuration:**
```bash
cd python-backend
python -c "from app.config import settings; print(settings)"
```

**Test Azure Connection:**
```bash
python -c "
from app.config import settings
from openai import AzureOpenAI

client = AzureOpenAI(
    api_key=settings.azure_openai_api_key,
    api_version=settings.azure_openai_api_version,
    azure_endpoint=settings.azure_openai_endpoint,
)
print('✓ Azure OpenAI connection successful!')
"
```

---

## Environment Variable Reference

### All Available Variables

```env
# Application
APP_NAME=Document Comparison Agent
ENVIRONMENT=development
PORT=5000

# Azure OpenAI (REQUIRED)
AZURE_OPENAI_API_KEY=
AZURE_OPENAI_ENDPOINT=
AZURE_OPENAI_DEPLOYMENT_NAME=
AZURE_OPENAI_API_VERSION=2024-02-15-preview
AZURE_OPENAI_EMBEDDING_DEPLOYMENT=text-embedding-ada-002

# Database
DATABASE_URL=sqlite:///./data/doccompare.db

# File Upload
MAX_FILE_SIZE_MB=50

# Processing
CHUNK_SIZE=1000
CHUNK_OVERLAP=200
SIMILARITY_THRESHOLD=0.75

# Storage
STORAGE_PATH=./storage/documents
DOCUMENT_RETENTION_DAYS=30

# Logging
LOG_LEVEL=INFO
LOG_FILE=./logs/app.log
```

---

## Next Steps

1. ✅ Create `.env` file with Azure OpenAI credentials
2. ✅ Adjust settings based on your use case
3. ✅ Start the application: `.\START.ps1` (Windows) or `python main.py` (Linux/Mac)
4. ✅ Upload test documents from `test-documents/` folder
5. ✅ Monitor logs for any configuration issues

## Support

- Check [QUICK_START_GUIDE.md](QUICK_START_GUIDE.md) for setup help
- Review [README.md](README.md) for feature documentation
- Check terminal output for detailed error messages

---

**Last Updated:** February 2026
