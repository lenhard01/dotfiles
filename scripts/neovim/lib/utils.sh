#!/usr/bin/env bash

# Basic colors
BOLD=$(tput bold)
BLUE=$(tput setaf 4)
RESET=$(tput sgr0)

# Detect script name to choose log file
caller_name=$(basename "$0")
log_file="$(dirname "$0")/../logs/${caller_name%.sh}.log"

log() {
  local msg="[$(date +'%Y-%m-%d %H:%M:%S')] ${BOLD}${BLUE}$*${RESET}"
  echo -e "$msg" | tee -a "$log_file"
}
