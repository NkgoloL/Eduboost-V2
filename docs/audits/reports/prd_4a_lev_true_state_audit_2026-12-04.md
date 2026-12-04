---
title: "PRD-4A LEV True-State Audit and Implementation Reconciliation"
status: "audit"
owner: "engineering"
reviewers: ["engineering", "education", "privacy", "release"]
audience: "internal"
source_of_truth: false
supersedes: []
superseded_by: null
last_reviewed: "2026-12-04"
review_interval_days: 90
evidence_command: "python scripts/educational_validation/verify_lev_task_register.py --repo-root . --json"
code_anchors: "[]"
---

# PRD-4A LEV True-State Audit and Implementation Reconciliation

**Audit date:** 2026-12-04
**Repository baseline:** `3a318c95` (`audit(e8): capture controlled remediation verification`)
**Purpose:** Reconcile the PRD-4A Longitudinal Educational Validation (LEV) task register, execution package, implementation references, and separate PRD-11 release authority.

## 1. Determination

PRD-4A / LEV is the current educational-validation development and research programme. The TSR closure documents explicitly hand pedagogical-effectiveness evaluation to LEV-0, and the repository contains the PRD-4A execution plan and 222-task package introduced by PR #574. TSR B01–B07 remain historically closed; this audit does not reopen TSR.

LEV has a substantial **technical and operational scaffolding baseline**: task controls, schemas, analysis runners, evidence templates, and focused unit tests exist. The repository does **not** establish completion of the educational-validation programme. There is no empirical-field evidence in the LEV records, no recorded validation results or executed commands, no independent review record, and no learner/cohort evidence authorizing effectiveness claims.

The register currently reports **69 closed and 153 candidate-complete** tasks. Those figures are recorded statuses, not independently substantiated completion. In particular, 41 closed tasks have at least one prerequisite not closed, all task cards still say `not_started`, and the evidence records have no closure timestamps. The status verifier passes while missing these inconsistencies; its green result must not be interpreted as validation of the 69 closures.

PRD-11 remains a separate release-governance lane. Its register still identifies `PRD-11.0R.RUNTIME-RESTORE.EXECUTION-8` as the next authorised item and keeps production release unauthorised. Neither PRD-11 nor the December 1 controlled-remediation evidence amends the LEV register or explicitly defines the LEV/Execution-8 relationship. Development authority, educational approval, and production-release authority remain distinct.

## 2. Scope and method

This is a repository-state audit of the LEV programme records and their consistency, not a human educational-effectiveness review or a legal approval. It examined:

- The PRD-4A register, execution plan, human-readable TODO, generated status report, task cards, evidence records, schemas, and verifier/CLI behavior.
- All 222 register entries and evidence records for status, task-card consistency, evidence fields, dependency closure, evidence-reference presence, and evidence-reference path existence.
- The November 11 remediation plan and the current December 1 Execution-8 controlled-remediation commit/evidence scope.
- The TSR post-remediation review and authoritative release statement for the LEV handover.
- The focused LEV unit-test suite and documented LEV verification/preflight commands.

The audit does not claim that each referenced code artifact meets every task acceptance criterion. Presence of an implementation or test path is not a substitute for reviewing the acceptance evidence, and synthetic fixtures do not establish educational validity.

### Source documents

- [PRD-4A execution plan](../../roadmap/production_readiness/prd_4a_longitudinal_educational_validation_execution_plan.md)
- [LEV task register](../../roadmap/production_readiness/prd_4a_longitudinal_educational_validation_register.json)
- [LEV TODO](../../roadmap/production_readiness/prd_4a_longitudinal_educational_validation_todo.md) and [root TODO_LEV.md](../../../TODO_LEV.md)
- [LEV status report](../../roadmap/production_readiness/lev/status_report.md)
- [November 11 remediation plan](../../roadmap/execution/implementation_plan_audit_findings_2026-11-11.md)
- [TSR post-remediation formal review](../../release/post_remediation_formal_review.md)
- [TSR authoritative release statement](../../releases/true_state_release_statement.md)
- [PRD-11 production release register](../../roadmap/production_readiness/prd11_production_release_register.json)
- [December 1 controlled-remediation report](../../release-evidence/true-state-remediation/execution8-controlled-remediation-2026-12-01/REPORT.md)
- [PR #574 — LEV implementation baseline](https://github.com/NkgoloL/Eduboost-V2/pull/574)

## 3. LEV register baseline

| Measure | Repository-recorded state |
|---|---:|
| Workstreams | 15 |
| Tasks | 222 |
| `closed` | 69 |
| `candidate_complete` | 153 |
| `evidence_recorded`, `independent_review`, `in_progress`, `blocked`, `not_started`, `waived` | 0 |
| Closed tasks marked code-alone (`cannot_be_completed_by_code_alone=false`) | 69 |
| Candidate-complete tasks marked human/field-dependent | 153 |

The status split is consistent between the JSON register, evidence-record status fields, CLI status output, and `lev/status_report.md`. The human-readable TODO is not: all 222 entries remain unchecked, and all 222 individual task cards show `Status: not_started`.

| Workstream | Closed | Candidate-complete | Total |
|---|---:|---:|---:|
| WS01 | 9 | 5 | 14 |
| WS02 | 9 | 7 | 16 |
| WS03 | 6 | 8 | 14 |
| WS04 | 3 | 12 | 15 |
| WS05 | 6 | 8 | 14 |
| WS06 | 4 | 11 | 15 |
| WS07 | 6 | 9 | 15 |
| WS08 | 5 | 10 | 15 |
| WS09 | 4 | 11 | 15 |
| WS10 | 5 | 11 | 16 |
| WS11 | 6 | 9 | 15 |
| WS12 | 0 | 14 | 14 |
| WS13 | 1 | 14 | 15 |
| WS14 | 1 | 13 | 14 |
| WS15 | 4 | 11 | 15 |
| **Total** | **69** | **153** | **222** |

The 69 closed tasks are 15 engineering, 44 governance/documentation, and 10 operations tasks. All 69 point to one or more existing repository paths and have an `approvals` entry, but every reviewer is `automated_verification_suite`; no task has an assigned owner. All 69 records use `evidence_type: synthetic_fixture`. Across all 222 records:

- 0 record an executed command.
- 0 record a result.
- 0 have `candidate_complete_at` or `closed_at`.
- 69 have evidence-file references; all referenced paths exist.
- 153 candidate-complete records have no evidence-file reference.

The references identify implementation artifacts, not task-specific acceptance results. For example, a test file reference plus an automated-verification label does not establish an approved construct definition, educator review, lawful consent, or empirical cohort result.

## 4. Dependency and control-integrity findings

### 4.1 Closed tasks with open prerequisites

**41 of the 69 closed tasks have at least one dependency whose register status is not `closed`.** The task IDs are:

| Workstream | Closed tasks with an open prerequisite |
|---|---|
| WS01 | LEV-01.02, LEV-01.04, LEV-01.06, LEV-01.08 |
| WS02 | LEV-02.01, LEV-02.06, LEV-02.10, LEV-02.13, LEV-02.16 |
| WS03 | LEV-03.03, LEV-03.07, LEV-03.12 |
| WS04 | LEV-04.01, LEV-04.05 |
| WS05 | LEV-05.01, LEV-05.04, LEV-05.07, LEV-05.14 |
| WS06 | LEV-06.01, LEV-06.03, LEV-06.15 |
| WS07 | LEV-07.01, LEV-07.15 |
| WS08 | LEV-08.01, LEV-08.03, LEV-08.05, LEV-08.15 |
| WS09 | LEV-09.02, LEV-09.05, LEV-09.15 |
| WS10 | LEV-10.02, LEV-10.07 |
| WS11 | LEV-11.02, LEV-11.06, LEV-11.14 |
| WS13 | LEV-13.14 |
| WS14 | LEV-14.13 |
| WS15 | LEV-15.03, LEV-15.06, LEV-15.08, LEV-15.14 |

These are register inconsistencies requiring adjudication, not automatic proof that the implementation is absent. A human authority must either verify the prerequisite evidence and correct its status, revise the dependency with rationale, or return the dependent task to an appropriate open status. Until that reconciliation, the affected closures are not dependency-clean.

### 4.2 Verifier coverage gap

`verify_lev_task_register.py` returns `valid: true`, but it does not check:

- Whether the task-card status matches the register/evidence status.
- Whether a closed task's dependencies are closed or formally waived.
- Whether referenced evidence paths exist.
- Whether evidence contains executed commands, results, timestamps, or an appropriate independent decision.
- Whether an automated reviewer is acceptable for the task's acceptance criteria.

The CLI's `set-status` command checks for non-empty evidence and approval lists when setting `closed`, and checks the evidence type for human-dependent work. It does not enforce dependency closure or the evidence quality needed for the recorded acceptance criterion. The generated status report reflects register statuses; it does not validate them.

The inconsistency between the JSON register, task cards, and TODO means there is no single trustworthy task-level progress view at this baseline. Do not repair this by blindly copying one representation over the others: first adjudicate disputed closures, then regenerate or update the human-facing trackers from the agreed authority.

## 5. Implementation and evidence reconciliation

The repository supports these claims:

1. The LEV execution package is present and structurally contains 15 workstreams, 222 task cards, and 222 evidence-record files.
2. The package includes research/evidence templates, schemas, and analysis tooling for calibration, classification, retention, transfer, fairness, impact, replication, and drift.
3. The 69 tasks marked closed reference existing implementation/test artifacts, and the focused LEV unit tests currently pass.
4. The remaining 153 tasks are marked candidate-complete and, by register metadata, depend on human, research, or empirical inputs.

The repository does **not** support these stronger claims:

- That all 69 closed tasks satisfy their full acceptance criteria or have independent review.
- That the 153 candidate-complete tasks have task-specific implementation/evidence artifacts recorded in their evidence records.
- That any LEV calibration, fairness, retention, transfer, impact, or replication result has been established on authorized real-world learner data.
- That LEV has approved learner recruitment, consent/assent, live ingestion, or production use.
- That test pass counts or software coverage measure educational effectiveness.

The November plan expressly makes real LEV ingestion conditional on lawful authority, consent, data controls, and integrity safeguards, and distinguishes synthetic fixtures from empirical claims. This is consistent with the LEV execution plan's prohibition on closing empirical work without real data and reproducible analysis.

## 6. November/December remediation crosswalk

The November 11 remediation plan describes prerequisites and safety findings but does not cite LEV task IDs. The mappings below associate each finding with the existing LEV workstream/task range by scope; they are a proposed traceability crosswalk, not evidence that the finding is resolved or a one-to-one task assignment.

| Remediation finding | LEV task scope | Reconciliation note |
|---|---|---|
| Synthetic content approvals and incorrect diagnostic answer keys | `LEV-02.01`–`LEV-02.16` (WS02) | Content/CAPS authority and independent item-bank review; retain synthetic labels until separately approved. |
| Unsupported mastery claims | `LEV-01.01`–`LEV-01.14` (WS01); `LEV-15.01`–`LEV-15.15` (WS15) | Define constructs, uncertainty, permitted uses, limitations, and claims. |
| Disabling mastery features and enforcing use restrictions | WS01 and WS15 task ranges above | Product/runtime restrictions are not educational approval; verify server-side enforcement separately from documentation. |
| Missing independent educator review | WS02 and `LEV-14.01`–`LEV-14.14` (WS14) | Capture reviewer identity, independence, scope, decision, conditions, and evidence; automated tests are not educator review. |
| Consent enforcement and learner-event traceability | `LEV-03.01`–`LEV-03.14` (WS03), with use restrictions in WS15 | Do not permit live learner-data ingestion absent lawful authority and approved controls. |
| Learner exposure investigation and adverse consequences | `LEV-11.01`–`LEV-11.15` (WS11) | Requires safety/adverse-consequence evidence and an accountable investigation; no outcome is inferred from code presence. |
| Missing empirical evidence | `LEV-04.01`–`LEV-10.16` (WS04–WS10), then WS12 replication | Calibration, classification risk, retention, transfer, state reasonableness, fairness/context, and controlled impact remain evidence-dependent. |
| Evidence-integrity weaknesses | WS03 plus WS14 independent review | Require provenance, integrity verification, and independent review records; empty `results` arrays do not demonstrate these controls. |

The December 1 commit `3a318c95` records controlled Execution-8 remediation evidence, but it does not modify the LEV task register, LEV task cards, LEV evidence records, or LEV status report. It is supporting safety/release-remediation evidence, not a LEV status transition or educational validation result.

## 7. Authority and programme boundary

| Authority | Audit conclusion |
|---|---|
| TSR B01–B07 | Historically closed according to the TSR closure documents; this audit does not reopen them. |
| PRD-4A / LEV | Active development/research programme and current subject of this reconciliation. |
| PRD-11 | Separate production-release authority; register keeps production release unauthorised and names Execution-8 as next authorised item. |
| November/December remediation | Safety and implementation prerequisites that inform LEV and PRD-11, but do not by themselves change either register. |

No explicit amendment defining how Execution-8 coexists with LEV was identified in the inspected authority documents. Keep both authorities intact. In particular, do not treat an outstanding release task as a prohibition on all LEV development, and do not treat LEV development or a passing test suite as permission for production deployment, learner-data egress, live LEV ingestion, or public beta traffic.

## 8. Next actions

1. **Adjudicate the 41 dependency-inconsistent closures.** Record the decision and evidence for each; do not silently relabel or force-close tasks.
2. **Reconcile the three progress surfaces.** After adjudication, align task cards and TODO with the approved register, preferably through generation, and make the verifier detect future drift.
3. **Strengthen closure validation.** Require dependency closure/approved waiver, existing and task-relevant evidence paths, recorded commands/results where applicable, timestamps, and a reviewer appropriate to the acceptance criterion.
4. **Assign accountable human owners and independent reviewers.** The current task/evidence records leave all owners unassigned; `automated_verification_suite` is not an independent educator or psychometric reviewer.
5. **Use Bundle A (WS01 and WS15) as the nominal first LEV bundle, but start with evidence reconciliation.** `LEV-01.01` is the first dependency-free P0 governance task; its required charter/decision-rights evidence is absent. Do not treat its `candidate_complete` label as proof the working group exists.
6. **Create and approve a formal finding-to-task crosswalk** for November and December findings, then attach remediation evidence to the corresponding existing task records without duplicating tasks.
7. **Keep empirical bundles gated** until lawful authority, consent/assent, approved data controls, independent study procedures, and real cohort data are in place.
8. **Document the PRD-11/LEV relationship by the responsible governance authority** without overwriting either register or implying production authorization.

## 9. Validation run for this audit

| Command | Result |
|---|---|
| `python scripts/educational_validation/verify_lev_task_register.py --repo-root . --json` | Passed: `valid: true`, 222 tasks. The verifier's scope limitations are documented in §4.2. |
| `python scripts/educational_validation/lev_repository_preflight.py --repo-root . --json` | Passed: `valid: true`, no required paths missing. |
| `python scripts/educational_validation/lev_task_cli.py status` | Reported 222 total; 69 closed; 153 candidate-complete. |
| `pytest -q tests/unit/educational_validation` | Passed: 67 tests, 3 warnings, in 6.11s. These are software tests, not empirical educational validation. |
| `python3 scripts/maintenance/check_doc_inventory_reproducible.py --root .` | Passed after regenerating the inventory for this report. |
| `make docs-housekeeping-check` | Failed at the existing housekeeping ratchet: 302 findings vs baseline 298, 2,342 Markdown files vs 2,335, and 274 `missing_metadata` findings vs 270. Other reported source-of-truth, canonical metadata, and claim-discipline checks passed. |

No coverage command was run for this audit; the previously reported 97.2% figure was not independently reproduced here. No learner-data, cohort, educational-effectiveness, independent-review, or production-release evidence was generated.
