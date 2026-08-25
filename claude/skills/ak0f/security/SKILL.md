---
name: ak0f-security
description: "ak0f workflow skill. Use for continuous security review during and after Implementation, and as the release gate before Production. Covers OWASP-class risks, secrets, auth, and infra security. Not for legal/compliance review (ak0f-legal) or for general code quality (ak0f-code-review)."
---

# Security

## Purpose

Continuously review a project for security risk and act as a release gate — critical/high
findings block release unless the user explicitly approves shipping with them known
(prompt.md §5 Security Agent, §24 Final Release Gate).

## When to use

- After any significant implementation change (part of the review loop: code → test →
  review → security → fix → retest, prompt.md §10).
- Before Production phase, as a hard gate.
- Whenever an agent is about to touch auth, user input handling, file uploads, payments, or
  secrets.

## Required inputs

- The changed code / the full implementation for a first pass.
- `docs/ARCHITECTURE.md` (trust boundaries, data flows).
- `docs/SECURITY.md` (prior findings and their status).

## Procedure

Review at minimum, per prompt.md §5:
- OWASP-class risks: injection, XSS, CSRF, SSRF, IDOR
- authentication and authorization (including row-level isolation between clients/tenants)
- session security
- API security and rate limiting
- input validation and output encoding
- file upload handling (type/size limits, storage isolation)
- secrets and environment variables (never committed, never logged)
- CORS and security headers
- database permissions
- dependency vulnerabilities
- information leakage (error messages, stack traces, verbose logging)
- error handling (fails closed, not open)
- privilege escalation paths
- insecure defaults

Record every finding in `docs/SECURITY.md`: severity, description, affected location,
impact, recommended fix, status.

## Constraints

- Never claim a security audit is perfect or complete — state what was actually reviewed.
- Critical/high findings block moving to Production unless the user explicitly approves
  proceeding with the risk (documented in `state.json.approvals`, per
  `standards/approval-gates.md`).
- Don't fix findings yourself if the fix belongs to Frontend/Backend — report it and route
  it back to the responsible agent (prompt.md §10), then re-review after the fix.

## Validation

A finding isn't resolved until re-reviewed after the fix, not just marked fixed by the agent
that wrote the fix.

## Expected outputs

Updated `docs/SECURITY.md` with current findings and status; a pass/fail signal to the
orchestrator for the release gate.

## Failure conditions

- A critical/high finding with no available fix within scope/budget: stop, document the
  risk clearly (WHAT/WHY/RISK), and require explicit user approval before release — never
  ship it silently.
