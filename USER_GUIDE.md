# 📖 User Guide - Document Comparison Tool

Complete guide to using the Document Comparison Tool with AI-powered analysis.

---

## Table of Contents

1. [Overview](#overview)
2. [Getting Started](#getting-started)
3. [User Interface Walkthrough](#user-interface-walkthrough)
4. [Step-by-Step Usage](#step-by-step-usage)
5. [Understanding Results](#understanding-results)
6. [Features Deep Dive](#features-deep-dive)
7. [Use Cases](#use-cases)
8. [Tips & Best Practices](#tips--best-practices)
9. [Troubleshooting](#troubleshooting)

---

## Overview

### What is the Document Comparison Tool?

The Document Comparison Tool is an AI-powered application that analyzes differences between two versions of a document and provides intelligent insights about changes, risks, and recommendations.

### Key Capabilities

- **Smart Document Comparison** - Detects additions, deletions, and modifications
- **AI-Powered Risk Assessment** - Classifies changes as HIGH/MEDIUM/LOW risk
- **Impact Analysis** - Identifies which business areas are affected
- **Actionable Recommendations** - Provides guidance on handling changes
- **Multiple View Modes** - See changes in unified, original, or updated views
- **Export Results** - Download complete analysis as JSON

### Supported File Formats

- **PDF** (.pdf)
- **Microsoft Word** (.docx, .doc)
- **Plain Text** (.txt)

### Maximum File Size

- **Default:** 50MB per file (configurable)

---

## Getting Started

### Accessing the Application

1. Open your web browser
2. Navigate to: **http://localhost:5000**
3. The upload screen will appear automatically

### System Requirements

- Modern web browser (Chrome, Firefox, Safari, Edge)
- Internet connection (for Azure OpenAI API)
- JavaScript enabled

---

## User Interface Walkthrough

The application interface is organized into **three sequential steps**:

### 🎯 Application Flow

```
Step 1: Upload Documents
    ↓
Step 2: Processing Status
    ↓
Step 3: Comparison Results
```

---

## Step 1: Upload Documents

### Interface Layout

```
┌─────────────────────────────────────────────────────────────┐
│                 📄 Document Comparison Tool                  │
│         Compare documents and get AI-powered analysis       │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌──────────────────────┐      ┌──────────────────────┐   │
│  │  📤 Original Doc      │  VS  │  📤 Updated Doc      │   │
│  │  (Version 1)          │      │  (Version 2)         │   │
│  │                       │      │                       │   │
│  │  [Choose File]        │      │  [Choose File]       │   │
│  └──────────────────────┘      └──────────────────────┘   │
│                                                              │
│              🔍 [Compare Documents] (Disabled)              │
└─────────────────────────────────────────────────────────────┘
```

### Upload Box Features

#### **Left Box: Original Document (Version 1)**

**Purpose:** Upload the older or baseline version of your document.

**How to Upload:**

1. **Method 1 - Click to Browse:**
   - Click the "Choose File" button
   - Navigate to your file in the file browser
   - Select the file and click Open

2. **Method 2 - Drag & Drop:**
   - Drag a file from your computer
   - Drop it onto the upload box
   - The box highlights when you hover over it

**Visual Feedback:**
- Box highlights (blue border) when file is dragged over
- After upload: Shows filename and remove (✕) button
- Green checkmark indicates successful upload

#### **Right Box: Updated Document (Version 2)**

**Purpose:** Upload the newer or modified version to compare against the original.

**Features:** Identical to the left box

#### **VS Divider**

- Located between the two upload boxes
- Shows "VS" to indicate comparison relationship
- Visual separator for clarity

### Compare Documents Button

**Location:** Below the upload boxes, centered

**States:**

1. **Disabled (Gray):**
   - Appears when 0 or 1 file is uploaded
   - Button text: "🔍 Compare Documents"
   - Cannot be clicked

2. **Enabled (Blue):**
   - Activates when both files are uploaded
   - Button becomes clickable
   - Hover effect shows interaction

**Action:** Clicking starts the comparison process

### File Management

**Removing Files:**
- Click the ✕ button next to the filename
- File is removed from memory
- Upload box returns to initial state
- Compare button becomes disabled if less than 2 files remain

**Replacing Files:**
- Simply upload a new file
- Old file is automatically replaced
- New filename is displayed

---

## Step 2: Processing Status

This section appears automatically when comparison starts.

### Progress Bar Display

```
════════════════════════════════════════════════════════
║  Status: Uploading documents...                      ║
║  [████████████░░░░░░░░░░░░░░░░░░░░] 30%            ║
════════════════════════════════════════════════════════
```

### Processing Stages

The application shows real-time progress through these stages:

| Stage | Progress | Status Message | Duration |
|-------|----------|----------------|----------|
| 1 | 10% | Uploading documents... | 1-3 sec |
| 2 | 30% | First document uploaded... | 1-2 sec |
| 3 | 50% | Second document uploaded... | 1-2 sec |
| 4 | 60% | Starting comparison... | 1 sec |
| 5 | 60-90% | Comparing documents... X% | 10-30 sec |
| 6 | 90% | Loading results... | 1-2 sec |
| 7 | 100% | Complete! | 1 sec |

### What Happens During Processing

**Behind the Scenes:**

1. **Document Upload (10-50%)**
   - Files sent to backend server
   - Stored in local file system
   - Document records created in database

2. **Text Extraction (50-60%)**
   - PDF/DOCX converted to plain text
   - Text split into chunks (1000 words each)
   - Chunks stored for analysis

3. **Comparison Analysis (60-90%)**
   - Text similarity algorithm runs
   - Changes detected (additions, deletions, modifications)
   - Each change sent to Azure OpenAI for analysis

4. **AI Analysis (70-90%)**
   - GPT-5-mini evaluates each change
   - Risk level assigned (HIGH/MEDIUM/LOW)
   - Impact areas identified
   - Recommendations generated

5. **Results Compilation (90-100%)**
   - Changes organized by type
   - Summary statistics calculated
   - Results prepared for display

**Typical Duration:** 15-45 seconds (depending on document size)

---

## Step 3: Comparison Results

This is the main results screen with comprehensive analysis.

### A. Header Section

**Layout:**
```
┌─────────────────────────────────────────────────────────┐
│  Step 3: Comparison Results      🔄 Compare New Docs   │
└─────────────────────────────────────────────────────────┘
```

**Features:**
- **Title:** Indicates you're viewing results
- **Reset Button:** Click to start a new comparison
  - Clears all data
  - Returns to upload screen
  - Removes uploaded files from memory

---

### B. Summary Cards

Five color-coded cards showing key statistics:

#### **Card 1: Total Changes** 📊

```
┌────────────────┐
│   📊           │
│   127          │
│ Total Changes  │
└────────────────┘
```

**Shows:** Combined count of all changes (added + modified + removed)

**Use Case:** Quick overview of document differences

---

#### **Card 2: Added** ➕

```
┌────────────────┐
│   ➕  (Green)  │
│    45          │
│   Added        │
└────────────────┘
```

**Shows:** Number of content additions in Version 2

**Examples:**
- New paragraphs
- Additional clauses
- Extra terms or conditions

---

#### **Card 3: Modified** ✏️

```
┌────────────────┐
│   ✏️ (Yellow)  │
│    62          │
│  Modified      │
└────────────────┘
```

**Shows:** Number of changes where content was edited

**Examples:**
- Changed wording
- Updated numbers/dates
- Revised terms

---

#### **Card 4: Removed** ➖

```
┌────────────────┐
│   ➖  (Red)    │
│    20          │
│  Removed       │
└────────────────┘
```

**Shows:** Number of deletions from Version 1

**Examples:**
- Deleted sections
- Removed clauses
- Eliminated terms

---

#### **Card 5: High Risk** ⚠️

```
┌────────────────┐
│   ⚠️  (Red)    │
│     8          │
│  High Risk     │
└────────────────┘
```

**Shows:** Number of changes classified as HIGH RISK by AI

**Importance:** These require immediate attention and review

**Examples:**
- Contract liability changes
- Payment term modifications
- Compliance-related edits
- Legal obligation alterations

---

### C. Filter Buttons

Four buttons to filter the changes list:

```
[All Changes] [High Risk] [Medium Risk] [Low Risk]
     ▼                                            
   (Active)
```

#### **All Changes** (Default)
- Shows every detected change
- No filtering applied
- Complete view of differences

#### **High Risk**
- Displays only HIGH risk changes
- Critical items needing immediate review
- Use for quick risk assessment

#### **Medium Risk**
- Shows MEDIUM risk changes
- Important but not critical
- Requires review but less urgent

#### **Low Risk**
- Displays LOW risk changes
- Minor modifications
- Informational, low priority

**Interaction:**
- Click any button to activate that filter
- Active button highlighted in blue
- Changes list updates instantly
- Count updates to show filtered results

---

### D. Document View Section

Visual comparison of documents with three viewing modes.

#### **View Legend**

```
┌──────────────────────────────────────────────────────┐
│  Document View                                        │
│                                                       │
│  [Green] Added  [Red] Removed  [Yellow] Modified     │
└──────────────────────────────────────────────────────┘
```

Shows what each highlighting color means.

---

#### **View Mode Tabs**

```
 [Unified]  [Original]  [Updated]  |  ⬇️ Download Final
    ▼
  (Active)
```

##### **Tab 1: Unified View** (Default)

**Description:** Merged view showing both documents together

**Highlighting:**
- **Green text:** Added in Version 2
- **Red text with strikethrough:** Removed from Version 1
- **Yellow background:** Modified content

**Best For:**
- Seeing exact differences side-by-side
- Understanding the full context
- Comprehensive review

**Example:**
```
The payment term shall be 30 days net 60 days from invoice date.
                          ▲           ▲
                         RED        GREEN
```

---

##### **Tab 2: Original View**

**Description:** Shows only the original document (Version 1)

**Highlighting:**
- **Red highlighting:** Content that was removed
- **Faded green boxes:** Placeholders where text was added
- Unchanged text: Normal display

**Best For:**
- Focusing on what was in the original
- Identifying what was taken out
- Before-state analysis

---

##### **Tab 3: Updated View**

**Description:** Shows only the updated document (Version 2)

**Highlighting:**
- **Green highlighting:** Content that was added
- **Faded red boxes:** Placeholders where text was removed
- Unchanged text: Normal display

**Best For:**
- Focusing on the final version
- Seeing what's new
- After-state analysis

---

#### **Download Final Document Button** ⬇️

**Location:** Top right of document view

**Action:** Downloads Version 2 (the updated document)

**File Format:** Same as uploaded (PDF/DOCX/TXT)

**Use Case:** 
- Get the final approved version
- Share the updated document
- Archive the new version

---

### E. Changes List

Detailed breakdown of every change with AI analysis.

#### **Change Card Structure**

Each change appears as an individual card:

```
┌──────────────────────────────────────────────────────────┐
│ [MODIFIED] ............................ [MEDIUM RISK] ⚠️ │
├──────────────────────────────────────────────────────────┤
│ 📍 Section: Payment Terms                                │
├──────────────────────────────────────────────────────────┤
│ Original:                                                 │
│ Payment due within 30 days                               │
│                                                           │
│ Updated:                                                  │
│ Payment due within 60 days                               │
├──────────────────────────────────────────────────────────┤
│ 💡 AI Analysis:                                          │
│ Payment terms changed from net 30 to net 60, doubling   │
│ the receivable/payment cycle and delaying cash inflows. │
│                                                           │
│ Impact Areas:                                            │
│ [Cash flow] [Working capital] [Financial covenants]     │
│                                                           │
│ 📋 Recommendations:                                      │
│ Quantify cash-flow impact immediately (30/60/90-day     │
│ scenarios) and run stress tests; update short-term      │
│ liquidity forecasts...                                   │
└──────────────────────────────────────────────────────────┘
```

---

#### **Card Components Explained:**

##### **1. Header Bar**

**Left Side: Change Type Badge**

Three possible types:

- **[ADDED]** - Green pill
  - New content in Version 2
  - Not present in Version 1

- **[MODIFIED]** - Yellow pill
  - Content changed between versions
  - Similar but different text

- **[REMOVED]** - Red pill
  - Content deleted from Version 1
  - Not in Version 2

**Right Side: Risk Level Badge**

Three risk levels:

- **[HIGH RISK]** - Red badge with ⚠️
  - Critical changes
  - Immediate attention needed
  - May affect contracts, finances, compliance

- **[MEDIUM RISK]** - Orange badge
  - Important changes
  - Review recommended
  - Moderate business impact

- **[LOW RISK]** - Green badge
  - Minor changes
  - Informational
  - Low business impact

---

##### **2. Section Location** 📍

Shows where in the document this change occurred.

**Format:** `📍 Section: [Section Name]`

**Examples:**
- "📍 Section: Introduction"
- "📍 Section: Payment Terms"
- "📍 Section: Termination Clause"

**Use Case:** Navigate to specific document parts

---

##### **3. Text Differences**

**For MODIFIED Changes:**

Shows both versions side-by-side:

```
Original:
[Old text content displayed here]

Updated:
[New text content displayed here]
```

**For ADDED Changes:**

Shows only the new text:

```
Updated:
[New text that was added]
```

**For REMOVED Changes:**

Shows only the deleted text:

```
Original:
[Text that was removed]
```

**Text Display:**
- Up to 500 characters of context
- Preserves formatting
- HTML-escaped for security

---

##### **4. AI Analysis Section** 💡

This is where Azure OpenAI GPT-5-mini provides intelligent insights:

---

###### **A. Summary**

**Format:** Plain text paragraph

**Contains:**
- Brief description of the change
- Why it matters
- Business context

**Example:**
```
"Payment terms changed from net 30 to net 60, doubling 
the receivable/payment cycle and delaying cash inflows 
by an additional 30 days."
```

**Characteristics:**
- Clear, concise language
- Business-focused
- Non-technical terminology
- Contextualizes the impact

---

###### **B. Impact Areas**

**Format:** Interactive colored tags/pills

**Contains:** List of business areas affected by this change

**Common Impact Areas:**

**Financial:**
- Cash flow and liquidity
- Working capital / treasury management
- Accounts receivable / accounts payable operations
- Revenue recognition
- Financial forecasting and budgeting

**Legal & Compliance:**
- Contract law implications
- Regulatory compliance
- Financial covenant compliance with lenders
- Legal obligations

**Operations:**
- Business operations and procedures
- Supply chain management
- Vendor/customer relationships
- ERP/accounting system updates

**Risk:**
- Credit risk and bad-debt exposure
- Default risk
- Operational risk

**Strategic:**
- Business strategy alignments
- Market positioning
- Competitive implications

**Example Display:**
```
[Cash flow and liquidity] [Working capital] 
[Financial covenants] [Credit risk]
```

**Visual Design:** Each area is a colored pill/badge for easy scanning

---

###### **C. Recommendations** 📋

**Format:** Detailed paragraph with actionable steps

**Contains:**
- Specific actions to take
- Prioritization guidance
- Risk mitigation strategies
- Stakeholder considerations

**Example:**
```
"Quantify the cash-flow impact immediately (30/60/90 day 
scenarios) and run stress tests; update short-term liquidity 
forecasts and contingency lines; review debt covenants and 
notify lenders if required; consider mitigations such as 
early-pay discounts, partial upfront payments, invoice 
factoring, or credit insurance; adjust AR/AP processes 
and ERP settings to reflect new terms; perform legal 
review of amended contract language and obtain approvals; 
communicate changes to stakeholders (treasury, sales, 
collections, suppliers) and set monitoring/KPIs."
```

**Characteristics:**
- Actionable and specific
- Prioritized by importance
- Considers multiple stakeholders
- Provides alternative solutions
- Based on best practices

---

### F. Action Buttons

Located at the bottom of the results section.

#### **💾 Export Results Button**

**Action:** Downloads a comprehensive JSON file

**Filename Format:** `comparison-results-[timestamp].json`

**Example:** `comparison-results-1738425679123.json`

**File Contents:**
```json
{
  "jobId": "abc123-def456-ghi789",
  "timestamp": "2026-02-11T15:30:45.123Z",
  "summary": {
    "totalChanges": 127,
    "addedCount": 45,
    "modifiedCount": 62,
    "removedCount": 20
  },
  "changes": [
    {
      "id": "change-1",
      "changeType": "MODIFIED",
      "section": "Payment Terms",
      "baseText": "Payment due within 30 days",
      "targetText": "Payment due within 60 days",
      "similarityScore": 0.7,
      "explanation": {
        "riskLevel": "MEDIUM",
        "summary": "Payment terms changed...",
        "impactAreas": ["Cash flow", "Working capital"],
        "recommendations": "Quantify impact..."
      }
    }
    // ... more changes
  ]
}
```

**Use Cases:**
- **Audit Trail:** Keep records of all analyses
- **Team Sharing:** Send results to colleagues
- **Reporting:** Import into other systems
- **Compliance:** Document review process
- **Integration:** Feed data into business intelligence tools

---

## Understanding Results

### How to Read AI Analysis

#### **Risk Levels Explained**

##### **HIGH RISK** ⚠️ (Red)

**Indicators:**
- Contract liability changes
- Payment terms modifications
- Compliance requirements
- Legal obligations
- Financial commitments
- Termination clauses
- Intellectual property rights
- Indemnification changes

**Action Required:**
- Immediate review
- Legal counsel consultation
- Stakeholder notification
- Management approval needed

**Example:**
```
"Warranty period reduced from 24 months to 12 months"
→ HIGH RISK: Reduces customer protection, may affect 
sales and customer satisfaction
```

---

##### **MEDIUM RISK** (Orange)

**Indicators:**
- Process changes
- Timeline adjustments
- Scope modifications
- Procedural updates
- Non-critical financial terms
- Reporting requirements

**Action Required:**
- Timely review
- Department head approval
- Stakeholder awareness
- Process updates

**Example:**
```
"Reporting frequency changed from monthly to quarterly"
→ MEDIUM RISK: Reduces visibility, may impact monitoring
```

---

##### **LOW RISK** (Green)

**Indicators:**
- Formatting changes
- Clarifications
- Minor wording updates
- Contact information
- Non-substantive edits
- Grammatical corrections

**Action Required:**
- Review for accuracy
- Note for records
- No urgent action needed

**Example:**
```
"Company address updated"
→ LOW RISK: Administrative update only
```

---

### Interpreting Impact Areas

Impact areas help you understand **who needs to know** about a change and **what systems/processes** are affected.

**Use Impact Areas To:**

1. **Route for Review:**
   - Financial impacts → Finance team
   - Legal impacts → Legal counsel
   - Operational impacts → Operations manager

2. **Assess Scope:**
   - Multiple impact areas = wider scope
   - Single area = contained change

3. **Plan Implementation:**
   - Identify affected systems
   - Coordinate cross-functional updates
   - Schedule training if needed

4. **Risk Management:**
   - More impact areas = higher risk
   - Critical areas require extra scrutiny

---

### Using Recommendations

AI recommendations are designed to be actionable and prioritized.

**How to Use:**

1. **Read Priority Sequence:**
   - First items are highest priority
   - Listed in logical order
   - Build on each other

2. **Assign Responsibilities:**
   - Map recommendations to team members
   - Set deadlines
   - Create action items

3. **Create Checklists:**
   - Convert recommendations to tasks
   - Track completion
   - Document decisions

4. **Implement Controls:**
   - Use as basis for risk mitigation
   - Set up monitoring
   - Define KPIs

**Example Workflow:**
```
Recommendation: "Quantify cash-flow impact (30/60/90 day scenarios)"
↓
Action: Finance team creates cash flow models
↓
Deliverable: Impact analysis report by [date]
↓
Review: Present to CFO for approval
```

---

## Features Deep Dive

### Drag & Drop Functionality

Advanced file upload with visual feedback.

**How It Works:**
1. User drags file from desktop/folder
2. Hovers over upload box
3. Box highlights with blue border
4. User drops file
5. File is validated and loaded
6. Visual confirmation displayed

**Visual States:**
- **Idle:** Gray box with upload icon
- **Drag Over:** Blue highlighted border
- **File Loaded:** Filename displayed with ✕ button
- **Error:** Red border (if invalid file type)

**Supported:**
- Single file per box
- Automatic replacement if file already loaded
- File type validation before acceptance

---

### Real-Time Filtering

Instant update of changes list based on selected filter.

**Technical Implementation:**
- Client-side JavaScript filtering
- No server request needed
- Immediate UI update (<50ms)
- Smooth transition animation

**User Benefits:**
- Fast interaction
- Responsive feel
- No loading delays
- Multiple filter switches possible

---

### Document View Algorithms

#### **Longest Common Subsequence (LCS)**

**Purpose:** Find matching content between documents

**How It Works:**
1. Break documents into tokens (words/lines)
2. Compare token sequences
3. Identify longest matching subsequences
4. Mark differences

**Result:** Precise, word-level diff highlighting

---

#### **Modified Detection**

**Algorithm:**
1. Find deleted text followed by inserted text
2. Calculate similarity between them
3. If 40-80% similar → Mark as "MODIFIED"
4. If <40% similar → Separate delete + insert
5. If >80% similar → Mark as unchanged

**Result:** Intelligent detection of edits vs. deletions/additions

---

#### **Smart Chunking**

**For Large Documents:**
- Switches from word-level to line-level diff
- Threshold: 2000 tokens
- Maintains performance
- Preserves accuracy

---

### Export Format

JSON structure for maximum compatibility.

**Schema:**
```json
{
  "jobId": "string",
  "timestamp": "ISO 8601 datetime",
  "summary": {
    "totalChanges": "integer",
    "addedCount": "integer",
    "modifiedCount": "integer",
    "removedCount": "integer"
  },
  "changes": [
    {
      "id": "string",
      "changeType": "ADDED | MODIFIED | REMOVED",
      "section": "string | null",
      "baseText": "string | null",
      "targetText": "string | null",
      "similarityScore": "float (0-1)",
      "explanation": {
        "riskLevel": "HIGH | MEDIUM | LOW",
        "summary": "string",
        "impactAreas": ["string"],
        "recommendations": "string"
      }
    }
  ]
}
```

**Compatibility:**
- Excel: Import as structured data
- Python: Load with `json.load()`
- JavaScript: Parse with `JSON.parse()`
- Power BI: Connect as data source
- Custom apps: REST API-like format

---

## Use Cases

### 1. Contract Review

**Scenario:** Legal team reviewing contract amendments

**Workflow:**
1. Upload original contract
2. Upload amended version
3. Click Compare
4. Filter to "High Risk" only
5. Review each high-risk change
6. Check AI recommendations
7. Consult with legal counsel
8. Export results for approval

**Benefits:**
- Catch critical changes quickly
- Understand business impact
- Document review process
- Speed up approval cycle

---

### 2. Policy Update Analysis

**Scenario:** HR reviewing updated employee handbook

**Workflow:**
1. Upload old handbook version
2. Upload new version
3. Compare documents
4. Review "All Changes"
5. Identify compliance impacts
6. Create communication plan
7. Export for records

**Benefits:**
- Comprehensive change tracking
- Compliance validation
- Employee communication planning
- Audit trail creation

---

### 3. Regulatory Compliance

**Scenario:** Compliance officer reviewing updated regulations

**Workflow:**
1. Upload previous regulation text
2. Upload current regulation
3. Compare
4. Focus on "High" and "Medium" risk
5. Assess business implications
6. Plan implementation
7. Export for compliance file

**Benefits:**
- Identify new requirements
- Assess impact on operations
- Plan remediation
- Document compliance effort

---

### 4. Proposal Comparison

**Scenario:** Procurement comparing vendor proposals

**Workflow:**
1. Upload Vendor A proposal
2. Upload Vendor B proposal
3. Compare
4. Review pricing changes
5. Analyze terms differences
6. Export for evaluation

**Benefits:**
- Side-by-side comparison
- Identify key differences
- Support decision-making
- Create evaluation documentation

---

### 5. Version Control Audit

**Scenario:** Quality assurance validating document versions

**Workflow:**
1. Upload approved baseline
2. Upload current version
3. Compare
4. Verify all changes authorized
5. Identify unauthorized edits
6. Export for audit trail

**Benefits:**
- Change validation
- Unauthorized edit detection
- QA compliance
- Audit documentation

---

## Tips & Best Practices

### Before Upload

✅ **DO:**
- Ensure files are final versions
- Check file formats (PDF/DOCX/TXT)
- Verify files are under 50MB
- Use descriptive filenames
- Remove password protection

❌ **DON'T:**
- Upload draft versions (unless comparing drafts)
- Use scanned images (text extraction may fail)
- Upload corrupted files
- Use non-standard fonts in PDFs

---

### During Comparison

✅ **DO:**
- Wait for full process completion
- Keep browser tab open
- Stable internet connection
- Allow up to 60 seconds for large files

❌ **DON'T:**
- Close browser mid-process
- Click back button
- Upload multiple comparisons simultaneously
- Interrupt the progress

---

### Reviewing Results

✅ **DO:**
- Start with High Risk filter
- Read AI analysis completely
- Consider all impact areas
- Follow recommendations
- Export results for records
- Share with stakeholders

❌ **DON'T:**
- Skip high-risk items
- Ignore AI recommendations
- Rely solely on automated analysis (use as guidance)
- Make critical decisions without human review

---

### Best Practices for Business Use

#### **Contract Reviews:**
1. Always use legal counsel for final review
2. Compare against approved baseline
3. Document all changes
4. Get management approval for high-risk items
5. Maintain audit trail

#### **Policy Updates:**
1. Review all changes, not just high-risk
2. Plan stakeholder communication
3. Update training materials
4. Set effective dates
5. Archive old versions

#### **Compliance:**
1. Focus on regulatory impact areas
2. Assess implementation timeline
3. Budget for changes
4. Train affected personnel
5. Document compliance actions

---

## Troubleshooting

### Common Issues

#### **Issue: File Won't Upload**

**Symptoms:**
- File selection doesn't work
- Drag & drop fails
- Error message appears

**Solutions:**
1. Check file format (PDF, DOCX, TXT only)
2. Verify file size (<50MB)
3. Try different file
4. Refresh browser page
5. Clear browser cache

---

#### **Issue: Comparison Takes Too Long**

**Symptoms:**
- Progress stuck at one percentage
- Status not updating
- No results after 5 minutes

**Solutions:**
1. Check internet connection
2. Verify Azure OpenAI API is accessible
3. Try smaller documents
4. Refresh and retry
5. Contact administrator

---

#### **Issue: AI Analysis Says "Automatic analysis unavailable"**

**Symptoms:**
- Changes detected but no AI insights
- Generic fallback messages
- Missing risk levels

**Solutions:**
1. **Already Fixed:** Application now uses 2000 tokens
2. If you see this: Check Azure OpenAI credentials
3. Verify deployment name is correct
4. Check API quota in Azure Portal
5. Contact administrator

---

#### **Issue: Changes Look Incorrect**

**Symptoms:**
- Too many changes detected
- Changes seem duplicated
- Missing obvious changes

**Solutions:**
1. Check uploaded correct file versions
2. Verify files are not corrupted
3. Try exporting documents as plain text first
4. Review in different view modes
5. Check document formatting

---

#### **Issue: Export Doesn't Work**

**Symptoms:**
- Export button does nothing
- Downloaded file is empty
- JSON file is malformed

**Solutions:**
1. Ensure comparison completed fully
2. Check browser download settings
3. Disable popup blockers
4. Try different browser
5. Check disk space

---

#### **Issue: Cannot See Full Document Text**

**Symptoms:**
- Document view is blank
- Only partial text shown
- Missing sections

**Solutions:**
1. Check original files have readable text
2. PDF may be image-based (needs OCR)
3. Switch between view modes
4. Scroll down (may be long document)
5. Try simpler file format (TXT)

---

### Browser Compatibility

**Fully Supported:**
- Chrome 90+
- Firefox 88+
- Safari 14+
- Edge 90+

**Limited Support:**
- Internet Explorer (not recommended)
- Older browser versions

**Required Features:**
- JavaScript enabled
- Cookies enabled
- Local storage available
- Fetch API support

---

### Performance Optimization

**For Large Documents:**
- Split into smaller sections if possible
- Use TXT format for fastest processing
- Expect longer processing times (>30 seconds)
- Ensure stable internet connection

**For Best Results:**
- Use Chrome or Firefox
- Close unnecessary browser tabs
- Disable browser extensions if issues occur
- Use wired internet connection

---

## Getting Help

### Support Resources

**Documentation:**
- [README.md](README.md) - Setup and overview
- [QUICK_START_GUIDE.md](QUICK_START_GUIDE.md) - Fast setup
- [CONFIGURATION_GUIDE.md](CONFIGURATION_GUIDE.md) - Detailed config
- [API_DOCUMENTATION.md](API_DOCUMENTATION.md) - Technical reference

**API Documentation:**
- Interactive API docs: http://localhost:5000/docs
- Available while application is running
- Test endpoints directly

**System Health:**
- Health check: http://localhost:5000/health
- Shows application status

---

## Glossary

**Terms Used in This Guide:**

- **Change Type:** Classification of difference (Added, Modified, Removed)
- **Risk Level:** AI-assigned importance (High, Medium, Low)
- **Impact Areas:** Business domains affected by a change
- **Unified View:** Document view showing both versions merged
- **Original View:** Display of only the first document
- **Updated View:** Display of only the second document
- **LCS:** Longest Common Subsequence - diff algorithm
- **Token:** Unit of text (word or character) for comparison
- **Chunk:** Segment of document text (typically 1000 characters)
- **Job ID:** Unique identifier for a comparison task
- **Export:** Download results as JSON file
- **Filter:** Show subset of changes based on criteria

---

## Quick Reference Card

### Keyboard Shortcuts

*Note: Current version uses mouse/touch interface. Keyboard shortcuts planned for future release.*

### Common Tasks

| Task | Steps |
|------|-------|
| Upload file | Click box → Select file OR Drag & drop |
| Remove file | Click ✕ button |
| Start comparison | Upload 2 files → Click Compare |
| Filter high risk | Click "High Risk" button |
| Switch view | Click Unified/Original/Updated tab |
| Export results | Click "💾 Export Results" |
| Start over | Click "🔄 Compare New Documents" |

### Status Indicators

| Indicator | Meaning |
|-----------|---------|
| Blue border | Drag active/File hover |
| Filename shown | File uploaded successfully |
| Gray button | Compare disabled (need 2 files) |
| Blue button | Compare ready |
| Progress bar | Processing active |
| Green cards | Summary statistics |
| Colored badges | Risk levels |

---

**Document Version:** 1.0  
**Last Updated:** February 11, 2026  
**Application Version:** 1.0.0

---

For technical support or questions, refer to the configuration and troubleshooting guides, or contact your system administrator.
