#!/bin/bash
# ./build.sh <where to put the exe>   needs Go and x86_64-w64-mingw32-windres
set -e
out=$(realpath -m "${1:-BukLasu-Addons-PC.exe}")
cd "$(dirname "$0")"
x86_64-w64-mingw32-windres --preprocessor=cat --preprocessor-arg="" app.rc -O coff -o rsrc_windows_amd64.syso
GOOS=windows GOARCH=amd64 CGO_ENABLED=0 go build -mod=vendor -buildvcs=false -trimpath -ldflags "-H windowsgui -s -w" -o "$out" .
