#!/usr/bin/env bash

playerctl --player=spotify metadata --format '{"text": "{{artist}} - {{title}}", "alt": "{{status}}", "class": "{{lc(status)}}"}' --follow 2>/dev/null

