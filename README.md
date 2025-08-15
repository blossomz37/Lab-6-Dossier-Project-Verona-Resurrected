# Documentation Your First Draft

This repository contains manuscript files and conversion tools for preparing documents for import into ProWriting Aid.

## Overview

This project includes:
- Original markdown files exported from your writing system
- Conversion script for ProWriting Aid compatibility
- DOCX versions for compatibility with other tools

## Directory Structure

```
Documentation_Your_First_Draft/
├── README.md                    # This file
├── Convert_YFD_to_PWA.sh       # Conversion script for ProWriting Aid
├── markdown/                   # Original markdown files
│   ├── Chapter_1.md
│   ├── Chapter_2.md
│   └── ... (Chapters 1-20)
├── markdown_pwa/              # ProWriting Aid ready files
│   ├── Chapter_1.md
│   ├── Chapter_2.md
│   └── ... (Chapters 1-20)
├── docx/                      # Word document versions
│   ├── Chapter_1.docx
│   ├── Chapter_2.docx
│   └── ... (Chapters 1-20)
├── book series - Verona Ressurected/
├── archive/
└── Screenshots/
```

## Convert YFD to PWA Script

### Purpose

The `Convert_YFD_to_PWA.sh` script prepares your markdown files for import into ProWriting Aid by:

1. **Converting heading levels**: Changes chapter headings from H1 (`#`) to H2 (`##`)
2. **Maintaining markdown format**: Keeps files in markdown for optimal ProWriting Aid compatibility
3. **Preserving originals**: Creates converted copies while leaving original files unchanged

### Usage

1. **Make the script executable** (one-time setup):
   ```bash
   chmod +x Convert_YFD_to_PWA.sh
   ```

2. **Run the conversion**:
   ```bash
   ./Convert_YFD_to_PWA.sh
   ```

3. **Output**: Converted files will be created in the `./markdown_pwa/` directory

### What the Script Does

- Scans the `./markdown/` directory for all `.md` files
- Converts lines starting with `# Chapter` to `## Chapter`
- Creates new files in `./markdown_pwa/` directory
- Provides progress feedback and summary

### Example Conversion

**Before (Original)**:
```markdown
# Chapter 17: The Dying Heart of Verona
```

**After (ProWriting Aid Ready)**:
```markdown
## Chapter 17: The Dying Heart of Verona
```

## File Formats

### Markdown Files (`/markdown/`)
- Original files exported from your writing system
- Chapter headings use H1 format (`# Chapter`)
- Complete manuscript content preserved

### ProWriting Aid Ready (`/markdown_pwa/`)
- Modified for ProWriting Aid import
- Chapter headings converted to H2 format (`## Chapter`)
- All other content identical to originals

### DOCX Files (`/docx/`)
- Microsoft Word compatible versions
- Generated using Pandoc
- Useful for sharing and collaboration

## ProWriting Aid Import Instructions

1. Run the conversion script: `./Convert_YFD_to_PWA.sh`
2. In ProWriting Aid, select "Import Document"
3. Choose files from the `markdown_pwa/` directory
4. Import chapters individually or as a collection

## Requirements

- **Bash shell** (included on macOS/Linux)
- **Pandoc** (for DOCX conversion)
  ```bash
  # Install on macOS with Homebrew
  brew install pandoc
  ```

## Notes

- Original files in `/markdown/` are never modified
- The script can be run multiple times safely
- All paths use relative references for cross-platform compatibility
- Suitable for version control and GitHub sharing

## Troubleshooting

### Script Permission Issues
```bash
chmod +x Convert_YFD_to_PWA.sh
```

### Missing Output Directory
The script automatically creates the `markdown_pwa` directory if it doesn't exist.

### No Files Found
Ensure you're running the script from the project root directory where the `markdown/` folder is located.

## Contributing

When adding new chapters:
1. Place original files in the `markdown/` directory
2. Run the conversion script to update ProWriting Aid versions
3. Commit both original and converted versions

## License

This project contains manuscript content and conversion utilities. Please respect copyright and intellectual property rights.
