$ErrorActionPreference = "Stop"
if (-not (Get-Command cargo -ErrorAction SilentlyContinue)) {
  Write-Host "Rust not found. Installing Rust with rustup..."
  $init = Join-Path $env:TEMP "rustup-init.exe"
  Invoke-WebRequest -Uri "https://win.rustup.rs/x86_64" -OutFile $init
  & $init -y --profile minimal --default-toolchain stable
  $env:Path = "$env:USERPROFILE\.cargo\bin;$env:Path"
}
Write-Host "Installing Kaos with the visual app..."
cargo install --git https://github.com/fmzbl-studio/kaos.git --locked --features visual --bin kaos --force
Write-Host "Installing the Rebis CLI..."
cargo install --git https://github.com/fmzbl-studio/rebis.git --locked --bin rebis --force
$iconDir = Join-Path $env:LOCALAPPDATA "Kaos"
New-Item -ItemType Directory -Force -Path $iconDir | Out-Null
Invoke-WebRequest -Uri "https://fmzbl.com/assets/app/kaos-icon.ico" -OutFile (Join-Path $iconDir "kaos.ico")
$kaos = Join-Path $env:USERPROFILE ".cargo\bin\kaos.exe"
$shell = New-Object -ComObject WScript.Shell
foreach ($dir in @([Environment]::GetFolderPath("Desktop"), [Environment]::GetFolderPath("Programs"))) {
  $link = $shell.CreateShortcut((Join-Path $dir "Kaos.lnk"))
  $link.TargetPath = $kaos
  $link.Arguments = "visual"
  $link.WorkingDirectory = $env:USERPROFILE
  $link.IconLocation = (Join-Path $iconDir "kaos.ico")
  $link.Description = "Kaos agent orchestration workspace"
  $link.Save()
}
Write-Host "Installed Kaos and Rebis. Open Kaos from the desktop or Start menu."
