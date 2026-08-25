# Security — {{Project Name}}

**Status:** Draft
**Last updated:** {{date}}

This document tracks security posture and findings. It is not a guarantee of security —
never claim a security audit is perfect (prompt.md §21).

## Scope reviewed

What's been checked so far (auth, IDOR, injection, XSS, CSRF, SSRF, session security, API
security, input validation, output encoding, file uploads, secrets/env vars, CORS, security
headers, rate limiting, DB permissions, dependency vulnerabilities, information leakage,
logging, error handling, privilege escalation, insecure defaults).

## Findings

| Severity | Description | Location | Impact | Recommended fix | Status |
|---|---|---|---|---|---|
| | | | | | |

Critical and high-severity findings block release unless explicitly approved by the user
(see `standards/approval-gates.md`).

## Secrets & environment

Where secrets live, how they're injected, confirmation none are committed to git.

## Dependency review

Last checked, any known vulnerabilities and their disposition.

---
*Owned by `ak0f-security`. Where that agent isn't available, whoever implements a project
should self-check against the scope list above before calling it done.*
