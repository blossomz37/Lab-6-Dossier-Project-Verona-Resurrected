#!/bin/bash

# Convert YFD to PWA
# Script to prepare markdown files for ProWriting Aid import
# Converts chapter headings from H1 (#) to H2 (##) format

echo "Converting YFD files for ProWriting Aid import..."
echo "================================================"

# Create output directory if it doesn't exist
mkdir -p "./markdown_pwa"

# Counter for processed files
count=0

# Process each markdown file in the markdown directory
for file in ./markdown/*.md; do
    if [ -f "$file" ]; then
        # Get the filename without the path
        filename=$(basename "$file")
        
        # Convert H1 chapter headings to H2
        # This specifically targets lines that start with "# Chapter" 
        sed 's/^# Chapter/## Chapter/g' "$file" > "./markdown_pwa/$filename"
        
        echo "Converted: $filename"
        ((count++))
    fi
done

echo "================================================"
echo "Conversion complete!"
echo "Processed $count files"
echo "Files ready for ProWriting Aid import are in: ./markdown_pwa/"
echo ""
echo "Note: All chapter headings have been converted from H1 (#) to H2 (##)"
echo "Original files remain unchanged in ./markdown/"
