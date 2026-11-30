#!/bin/sh
# Rebuilds the portal upload zip (only needed if portal/web/index.html changes; game updates go live without re-uploading).
cd "$(dirname "$0")/web" && rm -f ../../infinite-arena-portal.zip && zip -q -X ../../infinite-arena-portal.zip index.html && echo "built infinite-arena-portal.zip"
