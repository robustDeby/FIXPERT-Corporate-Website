Hosting & Deployment Checklist

Recommended setups
- Managed WordPress hosting (WP Engine, Kinsta, SiteGround) — easiest for performance and security.
- Alternative: DigitalOcean or AWS Lightsail with managed WP stack.

Required steps
1. Provision staging site (password-protected).
2. Install WordPress latest stable.
3. Install theme from `project/theme` and activate.
4. Install recommended plugins: small SEO (Yoast/RankMath), caching (WP Rocket or host caching), security (Wordfence), backup (UpdraftPlus).
5. Configure permalinks to `/%postname%/` and set site title.

DNS & SSL
- Add DNS records and provision SSL (Let's Encrypt via host).

Go-live
- Final QA on staging, run forms, check GA and search console, then push to production.
