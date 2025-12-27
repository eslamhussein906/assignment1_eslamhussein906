#!/bin/bash

# Assign arguments to variables
WRITEFILE=$1
WRITESTR=$2

# Check if both arguments are provided
if [ -z "$WRITEFILE" ] || [ -z "$WRITESTR" ]; then
    echo "Error: Missing arguments."
    echo "Usage: $0 <full_path_to_file> <text_string>"
    exit 1
fi

# Extract the directory path from the full file path
DIRPATH=$(dirname "$WRITEFILE")

# Create the directory path if it doesn't exist
if ! mkdir -p "$DIRPATH"; then
    echo "Error: Could not create directory path $DIRPATH"
    exit 1
fi

# Create the file and write the string, overwriting any existing content
if echo "$WRITESTR" > "$WRITEFILE"; then
    echo "File created successfully at $WRITEFILE"
else
    echo "Error: The file could not be created at $WRITEFILE"
    exit 1
fi