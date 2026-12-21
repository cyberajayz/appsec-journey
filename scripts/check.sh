#!/bin/bash
read -p "Enter filename: " file

if [ -f "$file" ]; then
  echo "YES, $file exists!"
  ls -lh "$file"
else
  echo "NO, $file not found."
fi
