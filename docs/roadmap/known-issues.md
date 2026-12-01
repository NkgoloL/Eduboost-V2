---
title: "Roadmap — Known Issues and Follow-up Remediation"
status: "active"
owner: "engineering"
reviewers: ['engineering', 'product']
audience: "internal"
source_of_truth: false
supersedes: []
superseded_by: null
last_reviewed: "2026-10-26"
review_interval_days: 90
evidence_command: "make docs-housekeeping-check"
code_anchors: "[]"
---
# Known Issues and Follow-up Remediation

This file tracks identified issues that are not prerequisites for the current
TSR-B01 closure. Each item preserves its scope, evidence, and required follow-up
without authorising release, deployment, traffic expansion, or payment processing.

## Frontend build-time API URL wiring

**Status:** Build contract implemented; deployment wiring remains open.

The public API URL is a build-time value embedded in the Next.js browser bundle. The
frontend image now requires `NEXT_PUBLIC_API_URL` in the builder, and production
Compose requires the caller to provide it. The committed `.env.production` no
longer points at the Render preview API. A runtime environment value cannot change
an already-built client bundle.

Azure Container Apps is the repository-declared production API target, but the
current Bicep configuration provisions no frontend and no pipeline passes its
`apiUrl` output into a frontend build. The frontend deployment must supply the
deployed ACA API URL explicitly before it can be considered aligned or verified.

**Required follow-up:** Connect the ACA `apiUrl` output to the chosen frontend
deployment build and verify the URL in the built browser bundle and deployed runtime.
