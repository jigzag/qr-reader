#!/bin/sh
# src.html に vendor/jsQR.js を埋め込んで index.html を作る
cd "$(dirname "$0")"
awk -v jf="vendor/jsQR.js" '{ if (index($0,"<script>/*JSQR*/</script>")) { print "<script>"; while ((getline l < jf) > 0) print l; print "</script>" } else print }' src.html > index.html
