# Quick Start: Building Simitone on macOS Apple Silicon

## TL;DR

```bash
# 1. Install .NET 9 SDK for macOS arm64
# Download from: https://dotnet.microsoft.com/download/dotnet/9.0

# 2. Clone and build
git clone <your-repo>
cd Sims
git checkout claude/apple-silicon-arm64-support-018DtgjVheboeGQ1krSGSZmz
./build-macos-arm64.sh

# 3. Run
cd Client/Simitone/Simitone.Windows/bin/Release/net9.0/osx-arm64/
./Simitone -path"/path/to/The Sims/"
```

## What Changed?

### Before (Windows-only)
- ❌ `net9.0-windows` target
- ❌ Windows Forms required
- ❌ DirectX only
- ❌ No arm64 support
- ❌ Rosetta required on M1/M2/M3

### After (Cross-platform)
- ✅ `net9.0` target (works on Windows, Linux, macOS)
- ✅ Windows Forms optional (only on Windows)
- ✅ OpenGL rendering (works everywhere)
- ✅ Native arm64 binaries
- ✅ No Rosetta needed

## Key Changes Made

1. **Project File** (`Simitone.Windows.csproj`)
   - Changed `net9.0-windows` → `net9.0`
   - Added runtime identifiers: `osx-arm64`
   - Made Windows Forms conditional
   - Added macOS MonoGame directory to build

2. **Program.cs**
   - Made Windows Forms imports conditional (`#if WINDOWS`)
   - Replaced MessageBox with Console on macOS/Linux
   - Added OSX to platform detection

3. **Build System**
   - Created `Monogame/MacOS/` directory
   - Uses MonoGame.DesktopGL (includes SDL2 for arm64)
   - Windows DirectX only on Windows

## Verify arm64 Build

```bash
# Should output "arm64" not "x86_64"
file Client/Simitone/Simitone.Windows/bin/Release/net9.0/osx-arm64/Simitone

# Expected: "Mach-O 64-bit executable arm64"
```

## Common Issues

### "The Sims 1 not found"
→ Use: `./Simitone -path"/Applications/The Sims/"`

### "Can't find MonoGame"
→ Build creates wrong directory. Check: `bin/.../osx-arm64/Monogame/MacOS/` exists

### Shows "Intel" in Activity Monitor
→ You're using Rosetta! Check .NET SDK is arm64: `dotnet --info | grep RID`

### Discord error on startup
→ Expected. Discord Rich Presence doesn't work on macOS (cosmetic only).

## Requirements

- macOS 11+ (Big Sur or newer)
- Apple Silicon (M1/M2/M3/M4)
- .NET 9 SDK (arm64 version)
- The Sims 1: Complete Collection

## Full Documentation

See `ARM64_MIGRATION_GUIDE.md` for complete details.
