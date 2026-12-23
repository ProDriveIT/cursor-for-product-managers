# Principia skills matrix and conflicts of interest register

**Status:** Canvas app published unshared (22 Dec 2026) · Flows FR-16 and FR-17 created and Off · Next: Test Card 1, then Stage 1  
**Timeline:** Approved 18 Dec 2026 · Build by **Monday 11 January 2027** · Stage 1 testing from 11 Jan · Stage 2 testing week following  
**Owner:** James Stock (Head of Operations, Pro Drive)  
**Client stakeholders:** Tom Needham-Bennett (Director of Operations, operational owner / co-owner / reviewer); Clive Garfield (CEO, co-owner / reviewer); Catherine Greene (Specialist Advisor, Stage 1 tester)  
**Commercial terms:** Time and materials at £115/hr ex VAT (expected under 3 working days; 2 lightweight email flows added 18 Dec inside T&M); **approved in writing by Tom Needham-Bennett on 18 December 2026**  
**Working PRD:** [`prd/prd-skills-matrix-and-coi-register.md`](./prd/prd-skills-matrix-and-coi-register.md) (v1.1 approved, 18 December 2026)  
**Parsed questionnaires:** [`inputs/questionnaires-2026-12-18.md`](./inputs/questionnaires-2026-12-18.md) · [`inputs/Skills & conflicts questionnaires.xlsx`](./inputs/Skills%20&%20conflicts%20questionnaires.xlsx)  
**Current assumptions:** [`assumptions/assumptions-principia-registers-v4.md`](./assumptions/assumptions-principia-registers-v4.md)  
**Task breakdown:** [`tasks/tasks-skills-matrix-and-coi-register.md`](./tasks/tasks-skills-matrix-and-coi-register.md) (Phase 2 expanded; ready to execute)  
**Technical continuity:** [`delivery-plan.md`](./delivery-plan.md) · [`prd/decision-principia-registers-v3.md`](./prd/decision-principia-registers-v3.md)  
**Company context:** [`../../company-level-context/prodrive-context.md`](../../company-level-context/prodrive-context.md)  
**Client operational pack (Supporting Data):** `35-clients/principia-advisory/AGENTS.md` (IT Glue org `4850001976590478`)  
**Build approach:** Code and CLI first against Principia's tenant (`Switch-M365Connection.ps1 principia` -> `m365 status` = `JStock_jit@principia-advisory.com`, plus `pac` CLI where supported); Studio UI only where Power Apps visual layout and formula wiring require it.

## Initiative goal

Deliver two simple forms in Microsoft Teams (and web browser) inside Principia Advisory's own Microsoft 365 tenant so around 50 staff can maintain their own 44-question skills matrix and conflicts of interest register in place, without duplicate rows, with strict per-user privacy (native SharePoint item-level permissions + `Contribute - No Delete`), dedicated service-account ownership, and static CSV exports ready for Principia's pivot-table dashboards, using no new per-user Microsoft subscription.

This is billable professional services delivery for an existing managed client. It is not a new Pro Drive product SKU and does not reorder the locked company product work order (EOS Operating Dashboard, Client Monthly Report, Self-Service Travel).

## Current status

- [x] Initiative folder set up (`/setup-initiative`)
- [x] Discovery diagnostic, research, opportunities, solutions v1/v2, and October proposal completed
- [x] Rough clickable mock-up and 4 screen examples shared with Catherine (`prototype/mock-up.html`, `prototype/screens/`)
- [x] Requirements meeting held with Catherine Greene and Tom Needham-Bennett (16 December 2026)
- [x] Meeting snapshot recorded ([`snapshot-requirements-meeting-2026-12-16.md`](./user-interviews/snapshots/snapshot-requirements-meeting-2026-12-16.md))
- [x] Approval ticket raised, T&M terms (£115/hr) and 11 Jan 2027 target signed off by Tom (18 December 2026)
- [x] Final 44-question Skills + 12-field Conflicts workbook archived and parsed ([`inputs/questionnaires-2026-12-18.md`](./inputs/questionnaires-2026-12-18.md))
- [x] PRD promoted to v1.1 approved (incl. Tom & Clive as co-owners/reviewers, visibility notice FR-18, and 2 email flows FR-16/FR-17) ([`prd-skills-matrix-and-coi-register.md`](./prd/prd-skills-matrix-and-coi-register.md))
- [x] Assumptions updated to v4 with 3 LoFA test cards ([`assumptions-principia-registers-v4.md`](./assumptions/assumptions-principia-registers-v4.md))
- [x] Phase 2 atomic sub-tasks expanded ([`tasks-skills-matrix-and-coi-register.md`](./tasks/tasks-skills-matrix-and-coi-register.md))
- [ ] Design brief (`/create-design-brief`) - **Skipped** (18 Dec 2026; prototype + PRD schema cover the 4 canvas screens)
- [x] Task 2.0 SharePoint slice: private site [Skills and Conflicts](https://principiaadv.sharepoint.com/sites/SkillsAndConflicts), 3 lists, `Contribute - No Delete`, 44 seeded questions, export views (22 Dec 2026). `scripts/Provision-PrincipiaRegisters.ps1` and `scripts/Test-PrincipiaRegisters.ps1` both re-ran clean.
- [x] Helper lists for the canvas and flows (22 Dec 2026): `Reminder Log`, `Staff Directory`, `App Reviewers`. Staff cannot read `Reminder Log` or `Staff Directory`. Directory rows are synced from the Stage 1 Entra groups.
- [x] Service-account licence: Microsoft 365 Business Basic at **£64.60 per annum** (James, 22 Dec 2026), assigned to `svc-registers@` the same day.
- [ ] Confirm 3 tiny follow-ups with Tom (whether seniority question is dropped, FR-16 reminder scope, IT-support wording in visibility notice)
- [x] Power Apps canvas app `Principia Skills & Conflicts` published (22 Dec 2026). Play URL: https://apps.powerapps.com/play/e/default-4817cf0f-305a-49b9-9457-c74d6d963b44/a/600d8284-3c76-4ef1-8a99-5da7768c3b48. Branding follows [principia-advisory.com](https://principia-advisory.com/). Unanswered skills stay blank. Section answered-counts are off. Save/reopen restore was checked on the service account. App is **not** shared with Staff.
- [x] FR-16 and FR-17 flows created as `svc-registers@` and left **Off**.
- [x] Store the reset `svc-registers@` password in Bitwarden (James, 22 Dec 2026)
- [ ] Record the Autotask ticket number
- [x] Power Platform consent for `ProDrive-Ops-CLI` in Principia (22 Dec 2026). Default environment `Principia Advisory SARL (default) (Upgrade)` has protection level Basic, so it is not a Managed Environment. `pac` remains on Pro Drive.
- [ ] Pass Test Card 1 (A1 privacy + non-delete), Standard licence check (A4), and 0 delegation warnings (A8) **<- next**
- [ ] Publish to Teams and share with Reviewers. Do not share with Staff until Stage 1 and 2 pass.
- [ ] Stage 1 testing with Catherine and Tom + Test Card 2 (A2 CSV pivot workbook refresh + multi-select check)
- [ ] Stage 2 pilot with 1 to 5 engagement leads + snapshots + Test Card 3 (A3 completion time)
- [ ] Refinement and rollout to all ~50 staff

## Framework path (selected skills and gateways)

Selected from the 20 skills and 3 subagents in `cursor-for-product-managers` for a client PS delivery now approved for build.

| # | Gateway | Skill / subagent | Status | When it fires |
| --- | --- | --- | --- | --- |
| 0 | Initiative setup | `/setup-initiative` | Done | Folder structure and README configured |
| 1 | Demand and premise check | `/product-diagnostic` | Done (Oct) | Historical record (`diagnostic-principia-registers.md`); commercial & owner gaps closed |
| 2 | Opportunities and solutions | `/create-opportunities`, `/generate-solutions` | Done (Oct) | Locked design: 3 SharePoint lists + Power Apps canvas in Teams + native item-level permissions |
| 3 | Working mock-up | `/build-prototype` | Done (Oct) | `prototype/mock-up.html` and 4 screenshots already shared with Catherine |
| 4 | Stakeholder capture | `/create-interview-snapshots` | Done (16 Dec) + **Later (Jan)** | 16 Dec meeting logged; re-run for Stage 1 and Stage 2 tester sessions |
| 5 | Product requirements | `/create-prd` | **Done (v1.1, 18 Dec)** | Approved baseline; minor edit only if Tom adds a seniority question |
| 6 | Assumptions and test cards | `/identify-test-assumptions` | **Done (v4, 18 Dec)** | Gate build and rollout on LoFA 1 (privacy/non-delete), LoFA 2 (CSV pivot/multi-select), LoFA 3 (Stage 2 completion) |
| 7 | Minimal design brief | `/create-design-brief` | **Skipped (18 Dec)** | Existing prototype + PRD schema cover the 4 Power Apps screens |
| 8 | Task breakdown | `/generate-tasks` | **Done (Phase 2, 18 Dec)** | Atomic CLI-first build and test sub-tasks ready to execute |
| 9 | Stage 2 synthesis | `/synthesize-snapshots` | **Later (Mid-Jan)** | After 3 to 5 Stage 2 engagement-lead snapshots exist; drives question trimming in Refinement |
| 10 | Document polish | `/writing-guide` | **Ongoing** | Apply to client-facing emails, handover notes, and rollout instructions (UK English) |
| All | Planning orchestration | `/initiative-planner` | **Active (Execution)** | Canvas published unshared and flows Off; next Task 5.0 Test Card 1 |

### Skills intentionally skipped (and why)

| Skill / subagent | Reason skipped |
| --- | --- |
| `/create-one-pager` | Superseded by the 27 Oct client proposal and 18 Dec written T&M approval |
| `/create-design-brief` | Prototype + PRD schema + 9-section workbook are specific enough for Power Apps Canvas build |
| `/generate-figma-prompt` | Building directly in Power Apps Canvas inside Teams; static Figma prompts add zero value |
| `/calculate-ice-score` | Billable client PS engagement (£115/hr) with an agreed 11 Jan target, not competing in an internal backlog |
| `/analyze-metrics` | No product analytics funnel in v1; judged on binary acceptance criteria and Stage 2 completion time |
| `/product-strategy-review`, `/product-vision-review`, `/okr-sparring-partner`, `/strategy-reviewer` | Company-level product strategy tools; this is single-client PS delivery outside the product work order |
| `/one-on-one-meeting` | Internal people-management workflow, unrelated |
| `/discovery-researcher` | Discovery is complete; only revisit if Stage 2 testing fails and forces a redesign |

## Folder structure

- **[inputs/](./inputs/)** - Raw client workbook (`Skills & conflicts questionnaires.xlsx`) and parsed schema (`questionnaires-2026-12-18.md`)
- **[user-interviews/](./user-interviews/)** - Stakeholder notes and Stage 1 / Stage 2 test snapshots
  - `snapshots/` - Individual session snapshots (`/create-interview-snapshots`)
  - `synthesis/` - Cross-session synthesis after Stage 2 (`/synthesize-snapshots`)
  - `transcripts/` - Raw recordings or notes
- **[opportunities/](./opportunities/)** - Opportunity map from October discovery
- **[assumptions/](./assumptions/)** - Assumption logs (`v1` to `v3`, current **`v4`**) and LoFA test cards (`/identify-test-assumptions`)
- **[solutions/](./solutions/)** - Solution explorations (`v1`, `v2`)
- **[design/](./design/)** - Skipped for v1
- **[prototype/](./prototype/)** - HTML mock-up (`mock-up.html`) and 4 screen PNGs sent to Catherine
- **[product-analytics/](./product-analytics/)** - Not used for v1
- **[prd/](./prd/)** - Current PRD v1.1, October decision records (`v0` to `v3`), October proposal, and Catherine reply
- **[tasks/](./tasks/)** - Implementation task list (`/generate-tasks`, Phase 2 expanded)

## Quick links

- [Approved PRD v1.1 (18 Dec 2026)](./prd/prd-skills-matrix-and-coi-register.md)
- [Parsed questionnaires (18 Dec 2026)](./inputs/questionnaires-2026-12-18.md)
- [Assumptions and test cards v4](./assumptions/assumptions-principia-registers-v4.md)
- [Task list (Phase 2 expanded)](./tasks/tasks-skills-matrix-and-coi-register.md)
- [Requirements meeting snapshot (16 Dec 2026)](./user-interviews/snapshots/snapshot-requirements-meeting-2026-12-16.md)
- [Technical delivery plan (27 Oct 2026)](./delivery-plan.md)
- [Decision record v3 (23 Oct 2026)](./prd/decision-principia-registers-v3.md)
- [October proposal](./prd/client-proposal-registers.md)
- [Prototype screens](./prototype/)

## Historical record (October 2026)

Earlier files (`diagnostic-principia-registers.md`, `research-findings-2026-10-22.md`, `decision-principia-registers-v0` to `v3`, `solutions-principia-registers-v1` and `v2`, `assumptions-principia-registers-v1` to `v3`) stay intact as the audit trail showing why Dataverse, Power Apps Premium, and pay-as-you-go were rejected in favour of standard-connector SharePoint lists + Power Apps.

---
*Configured using the `cursor-for-product-managers` initiative template and skills framework.*
