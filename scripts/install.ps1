# Install Glass Dark theme into Steam skins folder (symlink for development)
param(
	[string]$ThemePath = (Split-Path -Parent $PSScriptRoot)
)

$steamPath = (Get-ItemProperty -Path 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam' -ErrorAction SilentlyContinue).InstallPath
if (-not $steamPath) {
	Write-Error 'Steam installation not found in registry.'
	exit 1
}

$skinsDir = Join-Path $steamPath 'steamui\skins'
$linkPath = Join-Path $skinsDir 'glass-dark'

if (-not (Test-Path $skinsDir)) {
	New-Item -ItemType Directory -Path $skinsDir -Force | Out-Null
}

if (Test-Path $linkPath) {
	Write-Host "Removing existing: $linkPath"
	Remove-Item $linkPath -Force -Recurse
}

try {
	New-Item -ItemType SymbolicLink -Path $linkPath -Target $ThemePath -ErrorAction Stop | Out-Null
	Write-Host "Symlink created: $linkPath -> $ThemePath"
} catch {
	Write-Host "Symlink requires admin; using directory junction instead..."
	cmd /c mklink /J "$linkPath" "$ThemePath" | Out-Null
	if (Test-Path $linkPath) {
		Write-Host "Junction created: $linkPath -> $ThemePath"
	} else {
		Write-Error "Failed to link theme. Copy the folder manually to: $linkPath"
		exit 1
	}
}

Write-Host "Enable in Steam -> Millennium -> Client Theme -> Glass Dark"
