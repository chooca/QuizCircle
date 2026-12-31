# Security Policy

## Supported Versions

QuizCircle is continuously deployed from the `main` branch. Only the latest version on `main` (and the corresponding live Supabase deployment) receives security fixes.

| Version / Branch | Supported |
| ---------------- | --------- |
| `main` (latest)  | Yes       |
| Older commits    | No        |

## Reporting a Vulnerability

**Please do not report security vulnerabilities through public GitHub issues, pull requests, or discussions.**

To report a vulnerability privately:

1. Open a private report via **GitHub Security Advisories**:  
   [https://github.com/chooca/QuizCircle/security/advisories/new](https://github.com/chooca/QuizCircle/security/advisories/new)
2. Please include:
   - A clear description of the vulnerability and its potential impact.
   - Steps to reproduce (or a minimal proof of concept).
   - Any affected files, RPC functions, Edge Functions, or UI views.
   - Suggested remediation, if you have one.

> **Important:** Please do not test against real players' accounts, attempt denial-of-service (DoS) against the live app, or exfiltrate personal data.

## Response & Disclosure Process

- **Acknowledgment:** Within **3 business days** of receiving a report.
- **Triage & Assessment:** Within **7 business days**, with confirmation of severity and whether the issue is accepted.
- **Fix & Deployment:** Critical and high-severity issues are prioritized and patched directly on `main` and the live backend.
- **Coordinated Disclosure:** Once a fix is verified and deployed, we coordinate publication of a GitHub Security Advisory (with credit to the reporter if desired).

## Scope

In scope for this repository:

- Static React/TypeScript frontend (`src/`) deployed to GitHub Pages
- Supabase PostgreSQL schema, Row Level Security (RLS) policies, and `SECURITY DEFINER` RPCs (`supabase/schema.sql`, `supabase/migrations/`)
- Supabase Edge Function `auth-gateway` (`supabase/functions/auth-gateway/`)
- CI/CD deployment workflow (`.github/workflows/deploy.yml`)

Out of scope:

- Self-hosted forks or instances deployed with unchanged placeholder credentials
- Denial-of-service, volumetric brute-force, or automated load testing against the hosted instance
- Social engineering or physical access to a user's device / browser `localStorage`
- Third-party infrastructure issues in GitHub Pages or Supabase itself

## Security Architecture Summary

QuizCircle implements the following baseline controls:

- **No Secrets in Repository:** Only public Supabase keys (`VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`) are injected at build time via GitHub Secrets. `supabase/schema.sql` is generated from the hardened live schema and contains no active default credentials (only commented setup instructions).
- **Row Level Security (RLS):** Enabled on all tables in `public`. Direct table access is blocked; data flows through `SECURITY DEFINER` RPCs with fixed `search_path = public, extensions`.
- **Content Security Policy (CSP):** `index.html` sets a meta CSP restricting `default-src` and `script-src` to `'self'`, and `connect-src` to `'self'` plus the project's Supabase HTTPS/WSS domain.
- **Hashed Credentials:**
  - Admin password and group access code are stored as `bcrypt` hashes (`pgcrypto`).
  - Player recovery codes (12-character `XXXX-XXXX-XXXX` for new/regenerated codes; legacy 8-character codes supported) are stored as SHA-256 hashes only.
  - Admin sessions use random 256-bit tokens (2-hour TTL), stored as SHA-256 hashes in `public.admin_sessions`.
- **Per-IP Rate Limiting:** All authentication and code-verification flows route through the `auth-gateway` Edge Function, which enforces persistent 5-attempt / 15-minute lockouts per hashed client IP (`admin_auth:<ip_hash>`). Direct `anon`/`authenticated` execution on legacy auth RPCs is revoked.
- **Server-Side Scoring & Timing:** Answer validation, multipliers, streak/daily bonuses, anti-double-scoring, and elapsed-time checks (`public.question_attempts`) are enforced server-side.
- **Export Safety:** Admin CSV exports neutralize formula injection (`CWE-1236`).

## Known Design Notes

- In the browser, an authenticated player's own recovery code is kept in `localStorage` so they can remain signed in and copy it from their profile (masked by default with a show/hide toggle).
- If a player's recovery code is compromised or lost, an admin can regenerate a new 12-character code at any time, immediately invalidating the previous one.
- Per-IP rate limiting is inherently weaker against **IPv6 `/64` subnet rotation** than against IPv4; this is an accepted trade-off for a private Friends & Family app without mandatory email accounts or CAPTCHAs.
- The legacy dead global `'admin_auth'` bucket check in `_assert_admin` has been removed; admin session validation relies strictly on `public.admin_sessions` hashes and TTL.
