#!/usr/bin/env bash

set -e

echo "Building openIM SDK for WebAssembly..."
cd ..
GOOS=js GOARCH=wasm go build -trimpath -ldflags "-s -w" -o _output/bin/openIM.wasm wasm/cmd/main.go

echo "Copying to flutter_openim_sdk_ffi..."
mkdir -p ../flutter_openim_sdk_ffi/web
cp _output/bin/openIM.wasm ../flutter_openim_sdk_ffi/web/openIM.wasm

WASM_EXEC="$(go env GOROOT)/lib/wasm/wasm_exec.js"
if [ -f "$WASM_EXEC" ]; then
    cp "$WASM_EXEC" ../flutter_openim_sdk_ffi/web/wasm_exec.js
else
    # Fallback to the misc folder
    WASM_EXEC_FALLBACK="$(go env GOROOT)/misc/wasm/wasm_exec.js"
    if [ -f "$WASM_EXEC_FALLBACK" ]; then
        cp "$WASM_EXEC_FALLBACK" ../flutter_openim_sdk_ffi/web/wasm_exec.js
    fi
fi

echo "Web build completed."
