#!/bin/bash

# Set .NET environment
export DOTNET_ROOT="/Users/nellertcai/.dotnet"
export PATH="$DOTNET_ROOT:$PATH"

# Setup library overrides for hardcoded Linux paths in C# source
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"
APP_DIR="$SCRIPT_DIR/Nickvision.Parabolic.GNOME/bin/Release/net9.0/osx-arm64/publish"
LIB_DIR="$APP_DIR/lib_overrides"

if [ ! -d "$LIB_DIR" ]; then
    mkdir -p "$LIB_DIR"
fi

# Link libadwaita-1.so.0 -> libadwaita-1.dylib
if [ -f "/opt/homebrew/lib/libadwaita-1.dylib" ]; then
    ln -sf "/opt/homebrew/lib/libadwaita-1.dylib" "$LIB_DIR/libadwaita-1.so.0"
fi

# Link libgtk-4.so.1 -> libgtk-4.1.dylib (precautionary, though GirCore seems OK)
if [ -f "/opt/homebrew/lib/libgtk-4.1.dylib" ]; then
   ln -sf "/opt/homebrew/lib/libgtk-4.1.dylib" "$LIB_DIR/libgtk-4.so.1"
fi

# Export library path to include overrides and Homebrew location
export DYLD_LIBRARY_PATH="$LIB_DIR:/opt/homebrew/lib:$DYLD_LIBRARY_PATH"

if [ -d "$APP_DIR" ]; then
    echo "Launching Parabolic..."
    cd "$APP_DIR"
    ./Nickvision.Parabolic.GNOME "$@"
else
    echo "Error: Build directory not found at $APP_DIR"
    echo "Please ensure you have built the project successfully."
    exit 1
fi
