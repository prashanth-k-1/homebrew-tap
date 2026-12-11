#!/bin/bash
# ./release.sh 1.2.0  — point the formula at tag v1.2.0 of sql-workbench
set -euo pipefail
v="$1"; url="https://github.com/prashanth-k-1/sql-workbench/archive/refs/tags/v$v.tar.gz"
sha="$(curl -fsSL "$url" | shasum -a 256 | cut -d' ' -f1)"
sed -i.bak -E "s|^  url \".*\"|  url \"$url\"|; s|^  sha256 \".*\"|  sha256 \"$sha\"|" Formula/sql-workbench.rb
rm -f Formula/sql-workbench.rb.bak
echo "Formula now at v$v ($sha)"
