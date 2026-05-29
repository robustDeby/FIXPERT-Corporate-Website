<#
POC WordPress install script (PowerShell)

Requirements:
- WP-CLI installed and available in PATH (https://wp-cli.org/)
- MySQL database ready (name, user, password)
- WordPress files will be installed into the provided `-WpPath`

Usage example:
.\poc-install.ps1 -WpPath 'C:\inetpub\wwwroot\staging.fixpert.test' -DbName wp_fixpert -DbUser wpuser -DbPass secret -DbHost localhost -SiteTitle "FIXPERT Staging" -AdminUser admin -AdminPass AdminPass123 -AdminEmail admin@example.com -ThemeZip "..\fixpert-proto-theme.zip"
#>

[CmdletBinding()]
param(
  [Parameter(Mandatory=$true)] [string] $WpPath,
  [Parameter(Mandatory=$true)] [string] $DbName,
  [Parameter(Mandatory=$true)] [string] $DbUser,
  [Parameter(Mandatory=$true)] [string] $DbPass,
  [string] $DbHost = 'localhost',
  [Parameter(Mandatory=$true)] [string] $SiteTitle,
  [Parameter(Mandatory=$true)] [string] $AdminUser,
  [Parameter(Mandatory=$true)] [string] $AdminPass,
  [Parameter(Mandatory=$true)] [string] $AdminEmail,
  [string] $ThemeZip = '',
  [switch] $SkipDBCreate
)

function Require-WPCLI {
  $wp = Get-Command wp -ErrorAction SilentlyContinue
  if (-not $wp) {
    Write-Error "WP-CLI not found in PATH. Install from https://wp-cli.org/ and re-run script."
    exit 1
  }
}

Require-WPCLI

Write-Output "Preparing WordPress installation at: $WpPath"

if (-not (Test-Path $WpPath)) {
  New-Item -ItemType Directory -Path $WpPath -Force | Out-Null
}

Push-Location $WpPath

if (-not $SkipDBCreate) {
  Write-Output "Skipping DB creation; ensure database exists or set -SkipDBCreate to bypass creation step if you manage DB externally."
}

Write-Output "Downloading WordPress core..."
wp core download --allow-root

Write-Output "Generating wp-config.php..."
wp config create --dbname=$DbName --dbuser=$DbUser --dbpass=$DbPass --dbhost=$DbHost --allow-root

Write-Output "Installing WordPress..."
wp core install --url="http://localhost" --title="${SiteTitle}" --admin_user=$AdminUser --admin_password=$AdminPass --admin_email=$AdminEmail --skip-email --allow-root

if ($ThemeZip -ne '' -and (Test-Path $ThemeZip)) {
  Write-Output "Installing theme from $ThemeZip..."
  $themesDir = Join-Path $WpPath 'wp-content\themes'
  if (-not (Test-Path $themesDir)) { New-Item -ItemType Directory -Path $themesDir -Force | Out-Null }
  Expand-Archive -Path $ThemeZip -DestinationPath $themesDir -Force
  # Attempt to detect theme directory name (first folder in zip)
  $zip = [IO.Compression.ZipFile]::OpenRead($ThemeZip)
  $rootEntry = $zip.Entries | Where-Object { $_.FullName -match '^[^/]+/$' } | Select-Object -First 1
  if ($rootEntry) {
    $themeDirName = $rootEntry.FullName.TrimEnd('/')
    Write-Output "Activating theme: $themeDirName"
    wp theme activate $themeDirName --allow-root
  }
  $zip.Dispose()
}

Write-Output "Flushing rewrite rules and generating sitemap..."
wp rewrite flush --hard --allow-root

Write-Output "Done. WordPress POC install complete. Review staging site and login with the admin credentials provided."

Pop-Location
