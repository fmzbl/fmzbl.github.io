#!/bin/sh
# Install Fresco with the visual app, install the Fresco Script CLI, and add a desktop entry.
set -eu

if ! command -v cargo >/dev/null 2>&1; then
  if [ -x "$HOME/.cargo/bin/cargo" ]; then
    PATH="$HOME/.cargo/bin:$PATH"
  else
    echo "Rust not found. Installing Rust with rustup…" >&2
    curl --proto '=https' --tlsv1.2 -fsSL https://sh.rustup.rs | sh -s -- -y --profile minimal --default-toolchain stable >/dev/null
    PATH="$HOME/.cargo/bin:$PATH"
    export PATH
  fi
fi
BIN_DIR="${CARGO_INSTALL_ROOT:-$HOME/.cargo}/bin"

echo "Installing Fresco with the visual app…" >&2
cargo install --git https://github.com/fmzbl/fresco.git --locked --features visual --bin fresco --force
echo "Installing the Fresco Script CLI (fresco-script)…" >&2
cargo install --git https://github.com/fmzbl/fresco-script.git --locked --bin fresco-script --force

# Leave the commands on PATH for new shells where possible.
mkdir -p "$HOME/.local/bin"
[ -x "$BIN_DIR/fresco" ] && ln -sf "$BIN_DIR/fresco" "$HOME/.local/bin/fresco"
[ -x "$BIN_DIR/fresco-script" ] && ln -sf "$BIN_DIR/fresco-script" "$HOME/.local/bin/fresco-script"
FRESCO_BIN="$BIN_DIR/fresco"
[ -x "$FRESCO_BIN" ] || FRESCO_BIN="$HOME/.local/bin/fresco"

case "$(uname -s)" in
  Linux)
    DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
    ICON_DIR="$DATA/icons/hicolor/512x512/apps"
    mkdir -p "$ICON_DIR" "$DATA/applications"
    if command -v curl >/dev/null 2>&1; then
      curl -fsSL https://fmzbl.com/assets/app/fresco-icon.png -o "$ICON_DIR/fresco.png" 2>/dev/null || true
    fi
    DESKTOP="$DATA/applications/fresco.desktop"
    cat > "$DESKTOP" <<DESKTOP_EOF
[Desktop Entry]
Type=Application
Name=Fresco
Comment=Agent orchestration workspace
Exec=$FRESCO_BIN visual
Icon=$ICON_DIR/fresco.png
Terminal=false
Categories=Development;Utility;
StartupWMClass=fresco
DESKTOP_EOF
    chmod +x "$DESKTOP"
    for desktop_dir in "$HOME/Desktop" "$HOME/Área de trabajo" "$HOME/Escritorio"; do
      if [ -d "$desktop_dir" ]; then
        cp "$DESKTOP" "$desktop_dir/Fresco.desktop"
        chmod +x "$desktop_dir/Fresco.desktop"
        command -v gio >/dev/null 2>&1 && gio set "$desktop_dir/Fresco.desktop" metadata::trusted true 2>/dev/null || true
        break
      fi
    done
    command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$DATA/applications" >/dev/null 2>&1 || true
    command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -q "$DATA/icons/hicolor" >/dev/null 2>&1 || true
    ;;
  Darwin)
    APP="$HOME/Applications/Fresco.app"
    mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
    ICON="$APP/Contents/Resources/fresco.png"
    if command -v curl >/dev/null 2>&1; then
      curl -fsSL https://fmzbl.com/assets/app/fresco-icon.png -o "$ICON" 2>/dev/null || true
    fi
    if [ -f "$ICON" ] && command -v sips >/dev/null 2>&1 && command -v iconutil >/dev/null 2>&1; then
      ICONSET="$(mktemp -d)/AppIcon.iconset"
      mkdir -p "$ICONSET"
      for size in 16 32 128 256 512; do
        sips -z "$size" "$size" "$ICON" --out "$ICONSET/icon_${size}x${size}.png" >/dev/null 2>&1 || true
        sips -z "$((size*2))" "$((size*2))" "$ICON" --out "$ICONSET/icon_${size}x${size}@2x.png" >/dev/null 2>&1 || true
      done
      iconutil -c icns "$ICONSET" -o "$APP/Contents/Resources/AppIcon.icns" >/dev/null 2>&1 || true
    fi
    cat > "$APP/Contents/MacOS/fresco" <<LAUNCH_EOF
#!/bin/sh
exec "$FRESCO_BIN" visual "\$@"
LAUNCH_EOF
    chmod +x "$APP/Contents/MacOS/fresco"
    cat > "$APP/Contents/Info.plist" <<PLIST_EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Fresco</string>
<key>CFBundleDisplayName</key><string>Fresco</string>
<key>CFBundleIdentifier</key><string>com.fmzbl.fresco</string>
<key>CFBundleVersion</key><string>0.1.0</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleExecutable</key><string>fresco</string>
<key>CFBundleIconFile</key><string>AppIcon</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST_EOF
    touch "$APP"
    if [ -d "$HOME/Desktop" ]; then ln -sfn "$APP" "$HOME/Desktop/Fresco.app"; fi
    ;;
  *)
    echo "Desktop integration is available on Linux, macOS and Windows. Run: fresco visual" >&2
    ;;
esac

echo "Installed Fresco and Fresco Script. Open Fresco from the desktop or run: fresco visual" >&2
