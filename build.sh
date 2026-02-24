#!/bin/bash
set -e

APP="PetRock.app"
CONTENTS="$APP/Contents"
MACOS="$CONTENTS/MacOS"

# Clean previous build
rm -rf "$APP"

# Create .app bundle structure
mkdir -p "$MACOS"

# Compile
swiftc PetRock.swift -o "$MACOS/PetRock" -framework Cocoa -framework Foundation -O

# Write Info.plist
cat > "$CONTENTS/Info.plist" << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>PetRock</string>
    <key>CFBundleIdentifier</key>
    <string>com.petrock.app</string>
    <key>CFBundleName</key>
    <string>Pet Rock</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleVersion</key>
    <string>1.0</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0</string>
    <key>LSUIElement</key>
    <true/>
    <key>NSHighResolutionCapable</key>
    <true/>
</dict>
</plist>
EOF

echo "Built $APP successfully. Run with: open $APP"
