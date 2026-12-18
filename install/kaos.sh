#!/bin/sh
# Install Kaos with the visual app, install the Rebis CLI, and add a desktop entry.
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

echo "Installing Kaos with the visual app…" >&2
cargo install --git https://github.com/fmzbl-studio/kaos.git --locked --features visual --bin kaos --force
echo "Installing the Rebis CLI…" >&2
cargo install --git https://github.com/fmzbl-studio/rebis.git --locked --bin rebis --force

# Leave the commands on PATH for future shells where possible.
mkdir -p "$HOME/.local/bin"
[ -x "$BIN_DIR/kaos" ] && ln -sf "$BIN_DIR/kaos" "$HOME/.local/bin/kaos"
[ -x "$BIN_DIR/rebis" ] && ln -sf "$BIN_DIR/rebis" "$HOME/.local/bin/rebis"
KAOS_BIN="$BIN_DIR/kaos"
[ -x "$KAOS_BIN" ] || KAOS_BIN="$HOME/.local/bin/kaos"

case "$(uname -s)" in
  Linux)
    DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
    ICON_DIR="$DATA/icons/hicolor/512x512/apps"
    mkdir -p "$ICON_DIR" "$DATA/applications"
    if command -v curl >/dev/null 2>&1; then
      curl -fsSL https://fmzbl.com/assets/app/kaos-icon.png -o "$ICON_DIR/kaos.png" 2>/dev/null || true
    fi
    DESKTOP="$DATA/applications/kaos.desktop"
    cat > "$DESKTOP" <<DESKTOP_EOF
[Desktop Entry]
Type=Application
Name=Kaos
Comment=Agent orchestration workspace
Exec=$KAOS_BIN visual
Icon=$ICON_DIR/kaos.png
Terminal=false
Categories=Development;Utility;
StartupWMClass=kaos
DESKTOP_EOF
    chmod +x "$DESKTOP"
    for desktop_dir in "$HOME/Desktop" "$HOME/Área de trabajo" "$HOME/Escritorio"; do
      if [ -d "$desktop_dir" ]; then
        cp "$DESKTOP" "$desktop_dir/Kaos.desktop"
        chmod +x "$desktop_dir/Kaos.desktop"
        command -v gio >/dev/null 2>&1 && gio set "$desktop_dir/Kaos.desktop" metadata::trusted true 2>/dev/null || true
        break
      fi
    done
    command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$DATA/applications" >/dev/null 2>&1 || true
    command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -q "$DATA/icons/hicolor" >/dev/null 2>&1 || true
    ;;
  Darwin)
    APP="$HOME/Applications/Kaos.app"
    mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
    ICON="$APP/Contents/Resources/kaos.png"
    if command -v curl >/dev/null 2>&1; then
      curl -fsSL https://fmzbl.com/assets/app/kaos-icon.png -o "$ICON" 2>/dev/null || true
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
    cat > "$APP/Contents/MacOS/kaos" <<LAUNCH_EOF
#!/bin/sh
exec "$KAOS_BIN" visual "\$@"
LAUNCH_EOF
    chmod +x "$APP/Contents/MacOS/kaos"
    cat > "$APP/Contents/Info.plist" <<PLIST_EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Kaos</string>
<key>CFBundleDisplayName</key><string>Kaos</string>
<key>CFBundleIdentifier</key><string>com.fmzbl.kaos</string>
<key>CFBundleVersion</key><string>0.0.1</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleExecutable</key><string>kaos</string>
<key>CFBundleIconFile</key><string>AppIcon</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST_EOF
    touch "$APP"
    if [ -d "$HOME/Desktop" ]; then ln -sfn "$APP" "$HOME/Desktop/Kaos.app"; fi
    ;;
  *)
    echo "Desktop integration is available on Linux, macOS and Windows. Run: kaos visual" >&2
    ;;
esac

echo "Installed Kaos and Rebis. Open Kaos from the desktop or run: kaos visual" >&2
