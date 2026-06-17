# Security and Disclosure

## Authorization and scope

This is defensive security research. All analysis was performed on attacker-controlled artifacts in
an isolated analysis environment. No victim systems or victim data were accessed. Interaction with
attacker infrastructure was limited to retrieving publicly served payloads to disk; the operator
panel was accessed read-only (unauthenticated retrieval of the login page and public assets, no
authentication attempt). The macOS Mach-O was not executed natively; dynamic findings were obtained
through Unicorn emulation. This repository documents the threat for defenders and does not provide a
build or operation guide: it contains no operator credentials, no server code, and no live binaries.

## Provenance

- Source: the campaign's publicly reachable open-directory staging host and public download
  endpoints.
- Analysis window: 2026-06-10 to 2026-06-16.
- No access control was bypassed and no unauthorized access to any third-party system was performed.

## Coordinated disclosure

Affected parties are notified before publication.

| Party | Reason |
|---|---|
| abuse.ch (MalwareBazaar / URLhaus / ThreatFox) | Sample and IOC sharing |
| Google (Sites / Cloud abuse) | `sites.google[.]com/view/29125/...` lure hosted on Google infrastructure |
| Cloudflare abuse | `audiotroubleshooting[.]xyz`, `fewfwfwfwfwf[.]info`, `miov2…[.]online` are Cloudflare-fronted |
| Ledger security | Trojanized Ledger Live clone and hijacked auto-update feed (`app-update.yml` → `miov2…[.]online`) |
| Trezor / SatoshiLabs security | Unsigned Trezor Suite substitution |
| Hosting provider for `209.99.191[.]32` | Open-directory staging host |
| Hosting provider for `196.251.107[.]171:3000` | Operator panel / exfil C2 |
| X / Twitter | Account impersonating a real person to deliver the lure |

Lead brand-team reports with the SHA-256 hashes and the specific abused mechanism. Keep indicators
defanged and provide samples via MalwareBazaar links rather than attachments.

## Sample distribution

Samples are shared via MalwareBazaar (abuse.ch) and VirusTotal and referenced here by SHA-256, in
accordance with those platforms' terms.

## Recon assets

`artifacts/miolab/` and `artifacts/recon/` are the operator panel's own client-side files, included
as evidence of its structure. They contain no credentials and no server code (the dashboard script
reads a client-side `authToken` from `localStorage`).

## Data handling

The committed traces and logs were generated against a synthetic emulated environment and contain no
victim data. Confirm no analyst-host usernames or paths remain in committed files before publication.

## Reporting issues with this repository

Report anything unsafe to publish, mis-defanged, or inadvertently included via a private GitHub
Security Advisory. Do not refang an indicator in a public issue.
