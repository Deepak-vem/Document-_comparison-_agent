# 📄 Document Comparison Tool

AI-powered document comparison application that analyzes differences between document versions using Azure OpenAI. Features semantic analysis, risk assessment, and visual diff highlighting.

## ✨ Features

- **Smart Document Comparison** - Upload two versions of any document (PDF, DOCX, TXT)
- **AI-Powered Analysis** - Azure OpenAI analyzes changes and identifies risks
- **Visual Diff View** - Inline highlighting of added, modified, and removed content
- **Risk Assessment** - Automatic categorization of changes by risk level (High/Medium/Low)
- **Export Results** - Download comparison reports and final documents
- **Multiple View Modes** - Unified, Original, and Updated document views
- **Change Filtering** - Filter by change type or risk level

## 🚀 Quick Start

### Prerequisites

- **Python 3.11+** (Python 3.14 not recommended due to package compatibility)
- **Azure OpenAI** account with API access
- **Windows PowerShell** (for Windows) or **Bash** (for Linux/Mac)

### Installation

1. **Clone or Download** the repository

2. **Create Virtual Environment**
   ```powershell
   # Windows PowerShell
   python -m venv .venv311
   .venv311\Scripts\Activate.ps1
   
   # Linux/Mac
   python3 -m venv .venv311
   source .venv311/bin/activate
   ```

3. **Install Dependencies**
   ```powershell
   pip install -r python-backend/requirements.txt
   ```

4. **Configure Environment**
   
   Copy `.env.example` to `.env` and fill in your Azure OpenAI credentials:
   ```powershell
   copy .env.example .env
   # Edit .env with your credentials
   ```

5. **Run the Application**
   ```powershell
   # Windows
   .\START.ps1
   
   # Linux/Mac
   cd python-backend
   python main.py
   ```

6. **Access the Application**
   
   Open your browser to: **http://localhost:5000**

## ⚙️ Configuration

Edit the `.env` file with your Azure OpenAI settings:

```env
# Azure OpenAI Configuration
AZURE_OPENAI_API_KEY=your_api_key_here
AZURE_OPENAI_ENDPOINT=https://your-resource.openai.azure.com/
AZURE_OPENAI_DEPLOYMENT_NAME=gpt-5-mini  # or gpt-4, gpt-4o, etc.
AZURE_OPENAI_API_VERSION=2024-02-15-preview
AZURE_OPENAI_EMBEDDING_DEPLOYMENT=text-embedding-ada-002  # Optional

# Application Settings
MAX_FILE_SIZE_MB=50
CHUNK_SIZE=1000
CHUNK_OVERLAP=200
```

**Note:** Reasoning models like `gpt-5-mini` are fully supported and provide enhanced analysis capabilities.

## 📁 Project Structure

```
Document Comparison/
├── .env                        # Environment configuration (create from .env.example)
├── .env.example               # Template for environment variables
├── .gitignore                 # Git ignore rules
├── START.ps1                  # Application startup script (Windows)
├── README.md                  # This file
└── python-backend/
    ├── main.py                # FastAPI application entry point
    ├── requirements.txt       # Python dependencies
    ├── app/
    │   ├── __init__.py
    │   ├── config.py          # Configuration loader
    │   ├── database.py        # SQLite database setup
    │   ├── api/               # API endpoints
    │   │   ├── documents.py   # Document upload/download
    │   │   └── comparisons.py # Comparison operations
    │   ├── models/            # Database models
    │   │   └── models.py
    │   └── services/          # Business logic
    │       ├── comparison_service.py
    │       ├── document_processor.py
    │       ├── openai_service.py
    │       └── storage_service.py
    ├── data/                  # SQLite database storage
    ├── storage/               # Uploaded document files
    └── frontend/              # Web UI
        ├── index.html         # Main page
        ├── app.js             # Frontend logic
        └── styles.css         # Styling
```

## 🎯 Usage

### Step 1: Upload Documents
- Drag & drop or click to select two document versions
- Supported formats: PDF, DOCX, DOC, TXT
- Maximum file size: 50MB (configurable)

### Step 2: Processing
- Application extracts text from documents
- Performs semantic comparison
- AI analyzes changes and assesses risks

### Step 3: Review Results
- **Summary Cards** - Quick overview of total changes and risk levels
- **Document View** - Visual diff with inline highlighting
  - Green = Added content
  - Yellow = Modified content
  - Red = Removed content
- **Change List** - Detailed breakdown with AI explanations
- **Filters** - View by risk level (All/High/Medium/Low)

### Step 4: Export & Download
- **Export Results** - Download JSON report of all changes
- **Download Final Document** - Get the updated document file

## 🔧 Troubleshooting

### Application won't start
- Ensure Python 3.11 is installed: `python --version`
- Check virtual environment is activated
- Verify all dependencies installed: `pip install -r python-backend/requirements.txt`

### "Automatic analysis unavailable" error
- Check Azure OpenAI credentials in `.env`
- Verify API endpoint and deployment name are correct
- Ensure API key has proper permissions
- Check Azure OpenAI quota/rate limits
- **For reasoning models (gpt-5-mini):** Token limit is automatically set to 2000

### AI returns empty responses
**Cause:** Reasoning models like `gpt-5-mini` require higher token limits.
**Solution:** Already fixed - the app automatically uses 2000 tokens for completion.

### "DeploymentNotFound" error
- Verify deployment name in Azure Portal matches `.env` file exactly
- Check deployment is in "Succeeded" state in Azure
- Wait 5 minutes if deployment was just created

### File upload fails
- Check file size is under MAX_FILE_SIZE_MB limit (default: 50MB)
- Verify file format is supported (PDF, DOCX, TXT)
- Ensure sufficient disk space in `storage/` directory

### Port 5000 already in use
- Stop other applications using port 5000
- Or modify port in `main.py`: `uvicorn.run(app, host="0.0.0.0", port=8000)`

## 🛠️ Development

### Running in Development Mode

```powershell
cd python-backend
uvicorn main:app --reload --host 0.0.0.0 --port 5000
```

### API Documentation

Once running, visit:
- **Swagger UI**: http://localhost:5000/docs
- **ReDoc**: http://localhost:5000/redoc

### Adding New Document Formats

Edit `python-backend/app/services/document_processor.py` to add support for additional file types.

## 📝 License

This project is provided as-is for internal use.

## 🤝 Support

For issues or questions:
1. Check the Troubleshooting section above
2. Review API logs in the Python Backend terminal window
3. Verify Azure OpenAI service status

## 🔄 Updates

To update dependencies:
```powershell
pip install --upgrade -r python-backend/requirements.txt
```

---

**Powered by Azure OpenAI** | Built with FastAPI & Python
