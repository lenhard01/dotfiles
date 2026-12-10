#!/usr/bin/env bash
find "$(dirname "$0")/../logs" -type f -name "*.log" -mtime +14 -delete
