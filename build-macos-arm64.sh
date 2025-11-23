#!/bin/bash

# Build script for macOS Apple Silicon (arm64)
# This script builds Simitone natively for macOS arm64 without Rosetta

set -e  # Exit on error

echo "========================================"
echo "Building Simitone for macOS arm64"
echo "========================================"

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "Warning: This script is designed for macOS. Current OS: $OSTYPE"
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Check .NET SDK
echo "Checking .NET SDK..."
if ! command -v dotnet &> /dev/null; then
    echo "ERROR: .NET SDK is not installed"
    echo "Please install .NET 9 SDK for macOS arm64 from:"
    echo "https://dotnet.microsoft.com/download/dotnet/9.0"
    exit 1
fi

DOTNET_VERSION=$(dotnet --version)
echo "Found .NET SDK version: $DOTNET_VERSION"

# Check architecture
ARCH=$(uname -m)
echo "System architecture: $ARCH"

if [[ "$ARCH" == "arm64" ]]; then
    echo "✓ Running on Apple Silicon (arm64)"
else
    echo "⚠ Warning: Not running on arm64 ($ARCH). Build will target arm64 anyway."
fi

# Initialize FreeSO submodule if not already done
echo ""
echo "Initializing FreeSO submodule..."
if [ ! -f "FreeSO/.git" ]; then
    git submodule update --init --recursive
else
    echo "FreeSO submodule already initialized"
fi

# Clean previous builds
echo ""
echo "Cleaning previous builds..."
dotnet clean Client/Simitone/Simitone.sln -c Release

# Restore dependencies
echo ""
echo "Restoring NuGet packages..."
dotnet restore Client/Simitone/Simitone.sln

# Build for macOS arm64
echo ""
echo "Building for osx-arm64..."
dotnet build Client/Simitone/Simitone.sln \
    -c Release \
    -r osx-arm64 \
    --self-contained false

echo ""
echo "========================================"
echo "Build completed successfully!"
echo "========================================"
echo ""
echo "Output location:"
echo "  Client/Simitone/Simitone.Windows/bin/Release/net9.0/osx-arm64/"
echo ""
echo "To run the application:"
echo "  cd Client/Simitone/Simitone.Windows/bin/Release/net9.0/osx-arm64/"
echo "  ./Simitone"
echo ""
echo "Note: Make sure you have The Sims 1 installed and accessible."
echo "You can specify the path with: ./Simitone -path\"/path/to/The Sims/\""
