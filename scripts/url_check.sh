#!/bin/bash
read -p "Enter URL (start with https://): " url

status=$(curl -s -o /dev/null -w "%{http_code}" "$url")

if [ "$status" = "000" ]; then
  echo "NO, could not reach $url"
else
  echo "YES, $url replied with status: $status"
fi
