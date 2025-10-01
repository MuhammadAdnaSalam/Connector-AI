#!/bin/bash

# Initialize file counters
file_count=0

# Parsing command line arguments
while [[ "$#" -gt 0 ]]; do
    case $1 in
        -d|--dir) directory="$2"; shift ;; # Specify a directory
        *) echo "Unknown parameter: $1"; exit 1 ;;
    esac
    shift
done

# Check if the directory parameter is provided
if [ -z "$directory" ]; then
    echo "Usage: $0 -d <directory>"
    exit 1
fi

# Iterate over the files in the specified directory
echo "Files in $directory:"
for file in "$directory"/*; do
    file_name=$(basename "$file")
    echo "$file_name"
    file_count=$((file_count + 1))
    
    # Display RapidOCR commands
    ocr_command="rapidocr_onnxruntime -img \"$file\""
    echo "RapidOCR command: $ocr_command"
    
    # Processing files with RapidOCR
    echo "Processing OCR for $file_name:"
    eval $ocr_command | grep -oP "'[^']+'(?=, \d+\.\d+)"
done

# Display the total number of files
echo "Total number of files: $file_count"

