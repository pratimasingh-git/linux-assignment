#!/bin/bash
# ---------------------------------------------------------
# Script Name: download_file.sh
# Purpose: Downloads a file from the internet using wget/curl
#          and stores it inside a predefined download folder.
# Author: Pratima Singh
# Date: 16-11-2025
# ---------------------------------------------------------
# URL of file to download
FILE_URL="https://example.com/sample.pdf"

# Directory where the downloaded file will be stored
DOWNLOAD_DIR="/home/user/Downloads/auto_downloads"

# Create directory if not present
mkdir -p "$DOWNLOAD_DIR"
# Use wget to download (you can change to curl)
wget -P "$DOWNLOAD_DIR" "$FILE_URL"

echo "Download completed! File saved in: $DOWNLOAD_DIR"
