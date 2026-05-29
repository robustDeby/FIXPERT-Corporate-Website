FIXPERT POC Runbook

Included in this bundle:
- `fixpert-proto-theme.zip` — theme for WP install
- `install/poc-install.ps1` — PowerShell script (WP-CLI) to install WordPress and deploy theme
- `staging-checklist.md` — staging and QA checklist
- `README.md` — scaffold overview

Prerequisites (staging host):
- WP-CLI installed and available in PATH
- PHP 7.4+ and web server (Apache/IIS/Nginx)
- MySQL/MariaDB database and user

Quick install (example):
1. Copy bundle contents to the staging server.
2. Open PowerShell as Administrator and run:

```powershell
cd 'C:\path\to\project'
.\install\poc-install.ps1 -WpPath 'C:\inetpub\wwwroot\staging.fixpert.test' -DbName wp_fixpert -DbUser wpuser -DbPass 'DBPASSWORD' -SiteTitle 'FIXPERT Staging' -AdminUser admin -AdminPass 'AdminPass123!' -AdminEmail admin@example.com -ThemeZip '..\fixpert-proto-theme.zip'
```

Notes & post-install steps:
- Update `wp-config.php` with production salts if needed.
- Install recommended plugins (SEO, forms, caching) and configure email delivery.
- Run through `staging-checklist.md` for QA and mobile testing.
- Ensure staging is blocked from indexing (`noindex`) until approval.

Support: If you want, we can remotely run the install on your staging host or provide a one-hour setup session.
