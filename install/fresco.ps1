$ErrorActionPreference = "Stop"
if (-not (Get-Command cargo -ErrorAction SilentlyContinue)) {
  Write-Host "Rust not found. Installing Rust with rustup..."
  $init = Join-Path $env:TEMP "rustup-init.exe"
  Invoke-WebRequest -Uri "https://win.rustup.rs/x86_64" -OutFile $init
  & $init -y --profile minimal --default-toolchain stable
  $env:Path = "$env:USERPROFILE\.cargo\bin;$env:Path"
}
Write-Host "Installing Fresco with the visual app..."
cargo install --git https://github.com/fmzbl/fresco.git --locked --features visual --bin fresco --force
Write-Host "Installing the Fresco Script CLI (fresco-script)..."
cargo install --git https://github.com/fmzbl/fresco-script.git --locked --bin fresco-script --force
$iconDir = Join-Path $env:LOCALAPPDATA "Fresco"
New-Item -ItemType Directory -Force -Path $iconDir | Out-Null
Invoke-WebRequest -Uri "https://fmzbl.com/assets/app/fresco-icon.ico" -OutFile (Join-Path $iconDir "fresco.ico")
$fresco = Join-Path $env:USERPROFILE ".cargo\bin\fresco.exe"
$shell = New-Object -ComObject WScript.Shell
foreach ($dir in @([Environment]::GetFolderPath("Desktop"), [Environment]::GetFolderPath("Programs"))) {
  $link = $shell.CreateShortcut((Join-Path $dir "Fresco.lnk"))
  $link.TargetPath = $fresco
  $link.Arguments = "visual"
  $link.WorkingDirectory = $env:USERPROFILE
  $link.IconLocation = (Join-Path $iconDir "fresco.ico")
  $link.Description = "Fresco agent orchestration workspace"
  $link.Save()
}
Write-Host "Installed Fresco and Fresco Script. Open Fresco from the desktop or Start menu."
