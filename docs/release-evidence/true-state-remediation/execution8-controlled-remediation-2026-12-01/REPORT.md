# EduBoost V2 — E8-A / E8-B Updated True-State Audit

**Audit date:** 1 December 2026
**Commit:** `ac89f59383ee6bd49ce1ed4638ab7290ccc7200f`
**Scope:** `PRD-11.0R.RUNTIME-RESTORE.EXECUTION-8` only
**Conclusion:** Targeted safety checks reproduced. Execution-8 remains open; no release or operational authority is created by this report.

## Executive finding

WSL is accessible. Original checkout `master` remains at `ac89f59383ee6bd49ce1ed4638ab7290ccc7200f`, one commit ahead of `origin/master` (`212f0174fdc3e1a72aefc5de4e9c24847e459215`). The remote `codex/audit-remediation-2026-11` points to the audited SHA. The original nine modified files and their binary diff SHA-256 (`8d91b0334387572372e263e8c72a578283660eb72cabaeb7a2180748032b6fcf`) match the prior preservation record. They were not reset, stashed, or overwritten. The only intentional additions to that checkout for this response are this report and its evidence directory.

A clean isolated worktree was recreated at the audited SHA after WSL restart removed the previous `/tmp` worktree and ephemeral evidence. A fresh venv from `requirements/dev.txt` (CPython 3.12.3; FastAPI 0.141.1, pytest 9.0.3, Pydantic 2.13.4, SQLAlchemy 2.0.30, Alembic 1.13.1) ran the **24 committed targeted learner-safety tests: 24 passed, 0 failed, 0 skipped, 2 deprecation warnings**. The feature-flag verifier and route-inventory checker also passed under the pinned FastAPI version.

Migration source review and revision-local static SQL generation passed. Full-history offline migration generation failed in an older migration that calls SQLAlchemy inspection on Alembic's offline mock connection. No Postgres/Redis service was started, no database was connected, and no learner or deployment telemetry was accessed.

The whole-program verifier reports `valid: true`, but the remediation registry contains **174 tasks, 152 verified and 22 in_progress**. Its source accepts `in_progress` statuses as structurally valid, explicitly excludes invalid B07 from aggregate failure, and checks 23 proof-file hashes rather than executing the underlying drills/tests. Its green result is not completion evidence and does not close Execution-8.

## Baseline and authority

The production-readiness register records Execution-7 as the last recorded item, Execution-8 as next authorised, and a last-recorded timestamp of 20 August 2026. Production release, deployment, billing launch, live payment processing, public beta, release tagging and PRD-12 authorization are false. Coverage, advisory-static, dependency-audit, secret-baseline and all-release-gates flags are false. It also records `runtime_baseline_green=true` alongside `runtime_baseline_status=red_no_go_operational_hold_active`; the technical flag does not grant release authority.

Nine pre-existing modified paths remain: `.agent.md`, `.github/workflows/frontend-e2e.yml`, `app/frontend/.env.production`, `docker-compose.prod.yml`, `docker/Dockerfile.frontend`, `docs/roadmap/known-issues.md`, `docs/route_inventory.md`, `scripts/generate_route_inventory.py`, and `scripts/prod_frontend_deployment.py`. The evidence directory is under `docs/release-evidence/true-state-remediation/execution8-controlled-remediation-2026-12-01/`.

The dependency lock input is `requirements/dev.txt`; its hash and the complete `pip freeze --all` are archived alongside this report. The prior temporary worktree's five supplemental E8-B tests disappeared on WSL restart; they are **not claimed as reproduced** in this run.

## Learner-safety controls

| Control | Evidence/result | Boundary |
|---|---|---|
| Diagnostic and mastery off behavior | **Pass.** Canonical `app.api_v2` ASGI tests assert 403 and `feature_disabled` on sampled diagnostic, learner, parent progress, assessment, practice, onboarding and vertical-journey paths. | Not exhaustive across all deployed entrypoints. |
| Fail-closed configuration | **Pass.** Defaults are false; settings reject enabling either capability without pilot authorization; `check_learner_feature_flags.py` passes. | No deployment environment or secret store was inspected. |
| Actual dependency enforcement | **Pass for diagnostic mutation.** Test installs an observable permissive dependency override, asserts it ran, and observes request advance to auth instead of returning feature-disabled. | No equivalent mastery mutation assertion in this selection. |
| Generated content approval | **Pass.** Item/lesson/blueprint generators emit `ai_generated`; legacy generator cannot self-approve; seeder tests reject synthetic or timestamp-less approval and require external review register. | No populated serving DB or all import/seed mechanisms inspected. |
| Study-plan mastery use | **Pass at service level.** Test proves mastery repository is not called and neutral fallback is used. | Direct service test; ARQ job runner not exercised. |
| Cache/warm process, flag rotation | **Unverified.** No cache invalidation or live-process configuration change test. | Requires runtime test. |
| ARQ, scripts/CLI, second FastAPI app | **Unverified.** Not booted or driven. | Alternate-entrypoint audit remains. |
| Learner/parent frontend display | **Unverified.** No browser run. | No proof every screen hides mastery/level/placement. |

Exact test command is in `evidence-manifest.json`; captured output is `targeted-tests.txt`. Two warnings are Starlette TestClient/httpx deprecation and deprecated FastAPI 422 constant.

## Quarantine migration

`alembic/versions/20261123_1200_quarantine_auto_approved_content.py` creates `content_quarantine_20261123`, stores previous status/reviewer/timestamp, then changes matching diagnostic items and lessons to `ai_generated` and clears review identity. It targets synthetic reviewer UUIDs, LLM-generated items marked approved, reviewer-less human-reviewed items, and selected reviewer-less templated lessons. It retains the content rows.

Revision-local offline SQL generation succeeded:
- Upgrade: 2,256 bytes; SHA-256 `6abc1578d4f0406ac5fc3dc4504e00e6e728abb29f2b3edd0f39d7bb77d1a571`.
- Downgrade: 1,037 bytes; SHA-256 `62e29f088acc34f7bc1056fcd980dd627cfcba64a90392ea31abc5edee9ae475`.

Downgrade restores previous approval labels and reviewer metadata, then drops the quarantine table. Although reversible, it can re-expose quarantined content; do not use it operationally without a reviewed recovery decision and serving-path validation. Full-chain offline generation failed at `20260524_1800_repair_auth_extensions_schema.py`, which calls `sa.inspect(op.get_bind())` unsupported on Alembic's offline `MockConnection`. No live migration or row-count validation occurred.

## Exposure and blockers

Exposure is **unknown, not zero** for local DB, Compose, Render, ACA, learner delivery, submissions, and downstream copies. No serving DB, telemetry, learner account, payment service or external deployment was accessed. A proper incident assessment must separately count eligible records, actual API/tutor deliveries, submissions, and caches/embeddings/exports/derived plans; submissions are a lower bound on delivery.

| Item | State |
|---|---|
| Targeted 24 tests | Pass: 24 passed; 0 failed/skipped; 2 warnings |
| Feature-flag verifier | Pass |
| Route inventory under pinned FastAPI | Pass; deprecation warning |
| Revision-local migration SQL up/down | Pass, static only |
| Full migration chain offline | Fail: older migration requires live schema inspection |
| Disposable Postgres/Redis migration round trip | Not run; no confirmed disposable services |
| ARQ/background and frontend/browser tests | Not run |
| Cache/flag-rotation check | Not run |
| Environment-specific learner exposure | Unknown; data/telemetry access not authorized |
| Independent reviewer | Not present |
| Execution-8 completion | Not established |

Next authorized work: obtain a confirmed disposable Postgres/Redis stack and run migration upgrade/assertions/rollback there; secure environment inventory and named incident/privacy owner before exposure queries; test all ASGI and alternate worker/CLI entrypoints; test warm caches and frontend suppression; reconcile the 22 in-progress tasks and fix verifier semantics; source independent review. Until then preserve feature freeze, operational hold and every release restriction. This report does not authorize features, pilot, deployment, release, learner traffic, billing or payments and does not claim Execution-8 closure.
