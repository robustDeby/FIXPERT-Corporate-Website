Staging WordPress Checklist — FIXPERT POC

1) Provisioning
- Create staging server or hosting environment (password-protect or IP restrict).
- Point a staging subdomain (e.g., staging.fixpertjp.com) to the server.

2) Install WordPress
- Use `poc-install.ps1` (requires WP-CLI) or manual install.
- Create database and DB user; note credentials.

3) Theme & Plugins
- Upload and activate `fixpert-proto-theme.zip` in `wp-content/themes`.
- Install recommended plugins: SEO (RankMath/Yoast), caching (host or WP Rocket), security (Wordfence), backup (UpdraftPlus), contact form (WPForms or Contact Form 7 + Flamingo).

4) Content Migration
- Import Notion content (manual copy/paste into pages) and assign featured images.
- Configure menus and homepage.

5) Forms & Email
- Configure contact form notifications and storage (Flamingo/WPForms). Test end-to-end email delivery.

6) SEO & Analytics
- Install GA/GA4 (or Tag Manager), connect Search Console, and generate XML sitemap.
- Set appropriate robots rules for staging (noindex) until review complete.

7) Performance & Security
- Enable caching, gzip, and image optimization.
- Ensure SSL is provisioned.

8) QA
- Test on mobile breakpoints, form submissions, and basic accessibility.
- Test page speed and fix critical recommendations.

9) Handover & Launch Prep
- Create backup before going live.
- Prepare operations guide and schedule admin training.
