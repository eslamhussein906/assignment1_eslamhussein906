#!/bin/sh
# Author: islam hassan

# Assign arguments to named variables
filesdir=$1
searchstr=$2

# Check if both parameters were specified
if [ -z "$filesdir" ] || [ -z "$searchstr" ]; then
    echo "Error: Missing required arguments."
    echo "Usage: $0 <filesdir> <searchstr>"
    exit 1
fi


# Check if filesdir represents a directory
if [ ! -d "$filesdir" ]; then
    echo "Error: '$filesdir' is not a directory on the filesystem."
    exit 1
fi

# Count the number of files in the directory and all subdirectories
# -type f ensures we only count files, not directories
X=$(find "$filesdir" -type f | wc -l)

# Count the number of matching lines across all files
# grep -r searches recursively
# -o and wc -l are not used here because we want the count of lines containing the string
# grep -r "$searchstr" "$filesdir" | wc -l counts every line returned
Y=$(grep -r "$searchstr" "$filesdir" 2>/dev/null | wc -l)

# Print the final result
echo "The number of files are $X and the number of matching lines are $Y"