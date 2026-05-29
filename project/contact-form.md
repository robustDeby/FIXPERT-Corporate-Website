Contact Form Implementation Options

1) Lightweight custom form (PHP)
- Saves to WP database, sends admin email, basic nonce & spam checks.

2) Plugin-based (recommended for speed)
- Contact Form 7 or WPForms — easy admin, built-in spam controls, and storage addons.

Recommendation: Use WPForms (paid) or Contact Form 7 + Flamingo for submission storage.

Sample: Custom form can be added to `page-contact.php` and handled via `admin_post_nopriv` hooks.
