---
description: ak0f — build a one-page lead mockup from a template kit, with draft banner, dead-link hint and access tracking. Frontend only.
---

Invoke the `ak0f-orchestrator` skill in **`mockup`** mode and follow its `mockup` playbook.

Business / work requested: $ARGUMENTS

Reminders for this mode:

- **One page, never a website.** A mockup is a door-opener, not the argument. Hero, services,
  gallery, about the business *with founding year*, jobs, contact. Nothing else. Target under
  45 minutes. Drop the jobs section only if the trigger is not an open position.
- **Fill the kit, don't build from scratch.** Copy `<MOCKUP_KIT>` and replace the
  placeholders. No new components, no extra pages.
- **Three things ship with every mockup and are not optional:**
  1. the draft banner at the top,
  2. the dead-link hint — *"This website could be real"* — with **every nav entry and the
     burger** carrying `data-draft`,
  3. access tracking: a `track` and a `report` serverless function, with the report key as an
     **environment variable**, never in a file in the publish folder.
- **Images:** their own photos from their existing site, private draft only. Never map-service
  photos, never stock photos of other people's work. Gaps stay as marked placeholders and
  become the argument for real photography.
- **Colours:** their own brand colour on the accent variable if they have one, otherwise the
  template default. Never force your studio's look onto a trade business.
- `noindex` stays, delivery is an unlisted subdomain, and the mockup gets deleted 7 days after
  a rejection — **including the access log.**
- Skips Discovery, PRD, Architecture, Backend and Legal. This is pitch material, not a client
  deliverable, so there is no phase transition.
- **Verify before it counts as done.** `GET /api/track` → 405, `GET /report` without the key →
  a short `text/plain` 404, with the key → the table, and your own test visit shows up. A
  multi-KB HTML 404 means the function was never deployed.
- Never claim an IP identifies a person. It names a connection.

If your pipeline has a qualification gate before outreach, it applies before any of this — no
documented trigger, no mockup.

**This mode is optional and ships without a kit.** Set `<MOCKUP_KIT>` below to your own
one-page template, or delete this command and the `mockup` playbook from the orchestrator
skill.

`<MOCKUP_KIT>` = *(unset — point this at your own one-page mockup template)*

Resolve every standards path against `<WORKFLOW_ROOT>`, not against the working directory.
