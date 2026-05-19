# 🚀 Quick Start Guide - Document Comparison Tool

Get up and running with the Document Comparison Tool in 5 minutes!

## Prerequisites

- **Python 3.11+** (Python 3.14 not recommended)
- **Azure OpenAI** account with API credentials
- **Windows** (PowerShell) or **Linux/Mac** (Bash)
- **Browser** (Chrome, Firefox, Safari, or Edge)

## Step 1: Download & Setup

### Clone or Download the Project
```powershell
cd C:\Users\YourUsername\Downloads
git clone https://github.com/quadranttech-org/Document-Comparison-Agent.git
cd Document-Comparison-Agent
```

## Step 2: Configure Environment

### Create `.env` File
Copy the template and fill in your Azure OpenAI credentials:

**Windows (PowerShell):**
```powershell
copy .env.example .env
```

**Linux/Mac:**
```bash
cp .env.example .env
```

### Edit `.env` File
Open `.env` in your text editor and add your Azure OpenAI credentials:

```env
# Azure OpenAI Configuration (REQUIRED)
AZURE_OPENAI_API_KEY=your_api_key_here
AZURE_OPENAI_ENDPOINT=https://your-resource.openai.azure.com/
AZURE_OPENAI_DEPLOYMENT_NAME=gpt-5-mini
AZURE_OPENAI_API_VERSION=2024-02-15-preview

# Embedding Configuration (Optional - not currently used)
AZURE_OPENAI_EMBEDDING_DEPLOYMENT=text-embedding-ada-002

# Application Settings (Optional)
MAX_FILE_SIZE_MB=50
CHUNK_SIZE=1000
CHUNK_OVERLAP=200
```

**Supported Models:**
- `gpt-5-mini` (Recommended - reasoning model with deep analysis)
- `gpt-4o`, `gpt-4o-mini`, `gpt-4`, `gpt-35-turbo`

**How to get your credentials:**
1. Log in to [Azure Portal](https://portal.azure.com)
2. Navigate to your OpenAI resource
3. Go to "Keys and Endpoint" section
4. Copy your API key and endpoint URL
5. Check your deployment name in "Model deployments"

## Step 3: Start the Application

### Windows (PowerShell)
```powershell
.\START.ps1
```

### Linux/Mac (Bash)
```bash
cd python-backend
python main.py
```

**Expected Output:**
```
========================================
  APPLICATION READY!
========================================

Access Points:
   Web UI:      http://localhost:5000
   API Docs:    http://localhost:5000/docs

Services Running:
   - Python Backend (Port 5000)
   - Local File Storage
```

### Verify Azure OpenAI Connection (Optional)

Test your Azure OpenAI configuration:

```powershell
cd python-backend
python test_openai.py
```

**Expected Output:**
```
✓ SUCCESS: AI Analysis completed
Risk Level: MEDIUM
Summary: [Detailed analysis...]
Impact Areas: [List of areas...]
✓ Genuine AI response received!
```

If you see "Automatic analysis unavailable", check your Azure OpenAI credentials in `.env`.

## Step 4: Open the Web Interface

Open your browser and navigate to:
```
http://localhost:5000
```

## Step 5: Upload and Compare Documents

### Upload Documents
1. Click **"Upload Document 1"** button
2. Select your first document (PDF, DOCX, or TXT)
3. Click **"Upload Document 2"** button
4. Select your second document for comparison

### Configure Comparison
- **Similarity Threshold** (0.0 - 1.0): Higher = stricter matching
- **Risk Level Filter**: Choose High, Medium, or Low risk changes
- **Change Type Filter**: Filter by additions, deletions, or modifications

### View Results
- **Unified View**: See both documents side-by-side with highlighted changes
- **Original View**: View only the first document with change markers
- **Updated View**: View only the second document with change markers
- **Download Report**: Export comparison results as a JSON file

## Sample Test Documents

Sample documents are available in the `test-documents` folder for testing:

```
test-documents/
├── document1_product_spec.txt
├── document1_product_spec_modified.txt (Different version - good for testing)
├── document2_project_proposal.txt
├── document3_company_policy.txt
└── document4_short.txt
```

**Recommended Test:**
Compare `document1_product_spec.txt` with `document1_product_spec_modified.txt` to see how the tool highlights differences between similar documents.

## Common Issues & Solutions

### Issue: "Backend: FAILED TO START"
**Solution:**
1. Check `.env` file exists and has correct Azure OpenAI credentials
2. Verify Python 3.11+ is installed: `python --version`
3. Check internet connection to Azure services
4. Review terminal output for specific error messages

### Issue: "DeploymentNotFound" error
**Cause:** Deployment name doesn't match Azure OpenAI.
**Solution:**
1. Go to Azure Portal → Your OpenAI Resource → "Model deployments"
2. Copy the exact deployment name (case-sensitive)
3. Update `.env`: `AZURE_OPENAI_DEPLOYMENT_NAME=exact-name`
4. Restart application

### Issue: AI returns "Automatic analysis unavailable"
**Possible Causes:**
1. **Invalid API credentials** - Double-check your Azure OpenAI API key
2. **Quota exceeded** - Check Azure Portal for usage limits
3. **Deployment name mismatch** - Verify deployment name is exact
4. **Network issues** - Check firewall/proxy settings

**Quick Test:**
```powershell
cd python-backend
python test_openai.py
```

### Issue: Empty AI responses or generic summaries
**Status:** ✅ Fixed in latest version!
**Cause:** Reasoning models need higher token limits.
**Fix:** Application now uses 2000 tokens (automatically configured).

### Issue: "ModuleNotFoundError: No module named 'app'"
**Solution:**
1. Ensure you're running from the project root directory
2. Check virtual environment is activated
3. Run `pip install -r python-backend/requirements.txt` manually

### Issue: "Connection refused on localhost:5000"
**Solution:**
1. Wait 10-15 seconds after starting - the app needs time to initialize
2. Check if another application is using port 5000
3. Verify the backend process started by checking terminal output

### Issue: "File size exceeds limit"
**Solution:**
Update `MAX_FILE_SIZE_MB` in `.env`:
```env
MAX_FILE_SIZE_MB=100  # Increase to 100MB
```

## API Documentation

Interactive API documentation is available at:
```
http://localhost:5000/docs
```

You can test API endpoints directly from this interface:
- `POST /api/documents/upload` - Upload documents
- `POST /api/comparisons/compare` - Start comparison
- `GET /api/comparisons/{comparison_id}` - Get comparison results
- `GET /health` - Health check

## Stop the Application

**Windows:**
- Close the PowerShell window, or
- Press `Ctrl+C` in the terminal

**Linux/Mac:**
```bash
Press Ctrl+C
```

## Next Steps

- Read the full [README.md](README.md) for advanced features
- Check [Configuration Guide](CONFIGURATION_GUIDE.md) for detailed setup
- Review [API Documentation](http://localhost:5000/docs) for programmatic access
- Upload sample documents from `test-documents` folder

## Support

For issues or questions:
1. Check the [README.md](README.md) for detailed documentation
2. Review API docs at http://localhost:5000/docs
3. Check terminal output for error messages
4. Verify Azure OpenAI credentials and API quota

---

**Ready to compare documents?** 🎉

Upload two documents and let the AI do the work!
