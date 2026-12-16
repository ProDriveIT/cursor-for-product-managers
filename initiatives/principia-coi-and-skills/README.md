# Principia skills matrix and conflicts of interest register

**Status:** PRD v0.1 draft (for Principia review) · Pre-build  
**Timeline:** Inputs 16 to 17 Dec 2026 · Build by **11 January 2027** · Stage 1 testing from 11 Jan · Stage 2 testing week following  
**Owner:** James Stock (Head of Operations, Pro Drive)  
**Client stakeholders:** Catherine Greene (Specialist Advisor); Tom Needham-Bennett (Director of Operations, operational owner; replaced Vikki Barron)  
**Commercial terms:** Time and materials at £115/hr ex VAT (expected under 3 working days); approval by Pro Drive ticket + Principia reply to automated email  
**Working PRD:** [`prd/prd-skills-matrix-and-coi-register.md`](./prd/prd-skills-matrix-and-coi-register.md) (v0.1 draft, 16 December 2026)  
**Current assumptions:** [`assumptions/assumptions-principia-registers-v3.md`](./assumptions/assumptions-principia-registers-v3.md)  
**Task breakdown:** [`tasks/tasks-skills-matrix-and-coi-register.md`](./tasks/tasks-skills-matrix-and-coi-register.md) (Phase 1 parent tasks; reply Go to expand)  
**Technical continuity:** [`delivery-plan.md`](./delivery-plan.md) · [`prd/decision-principia-registers-v3.md`](./prd/decision-principia-registers-v3.md)  
**Company context:** [`../../company-level-context/prodrive-context.md`](../../company-level-context/prodrive-context.md)  
**Client operational pack (Supporting Data):** `35-clients/principia-advisory/AGENTS.md` (IT Glue org `4850001976590478`)  
**Build approach:** Code and CLI first against Principia's tenant (`Switch-M365Connection.ps1 principia` -> `m365 status` = `JStock_jit@principia-advisory.com`, plus `pac` CLI where supported); Studio UI only where Power Apps / Power Automate visual wiring requires it.

## Initiative goal

Deliver two simple forms in Microsoft Teams (and web browser) inside Principia Advisory's own Microsoft 365 tenant so around 50 staff can maintain their own skills matrix and conflicts of interest register in place, without duplicate rows, with strict per-user privacy, dedicated service-account ownership, and static Excel/CSV exports ready for Principia's pivot-table dashboards, using no new Microsoft subscription.

This is billable professional services delivery for an existing managed client. It is not a new Pro Drive product SKU and does not reorder the locked company product work order (EOS Operating Dashboard, Client Monthly Report, Self-Service Travel).

## Current status

- [x] Initiative folder set up (`/setup-initiative`)
- [x] Discovery diagnostic, research, opportunities, solutions v1/v2, and October proposal completed
- [x] Rough clickable mock-up and 4 screen examples shared with Catherine (`prototype/mock-up.html`, `prototype/screens/`)
- [x] Requirements meeting held with Catherine Greene and Tom Needham-Bennett (16 December 2026)
- [x] Meeting snapshot recorded ([`snapshot-requirements-meeting-2026-12-16.md`](./user-interviews/snapshots/snapshot-requirements-meeting-2026-12-16.md))
- [x] PRD v0.1 drafted and logged ([`prd-skills-matrix-and-coi-register.md`](./prd/prd-skills-matrix-and-coi-register.md))
- [x] Assumptions updated to v3 with 3 LoFA test cards ([`assumptions-principia-registers-v3.md`](./assumptions/assumptions-principia-registers-v3.md))
- [x] Phase 1 parent tasks drafted ([`tasks-skills-matrix-and-coi-register.md`](./tasks/tasks-skills-matrix-and-coi-register.md))
- [ ] Approval ticket raised and £115/hr rate sent in writing (James, 16 Dec) **<- next**
- [ ] Final question spreadsheet and list mock-up received from Principia (16 or 17 Dec)
- [ ] Schema reconciled (tall vs wide mock-up) and 3 open questions closed
- [ ] Sub-tasks expanded (`Go` on parent task list)
- [ ] Build completed and Test Card 1 (A1 privacy + non-delete + Standard licence check) passed (by 11 Jan 2027)
- [ ] Stage 1 testing with Catherine and Tom + Test Card 2 (A2 pivot workbook refresh) passed
- [ ] Stage 2 pilot with 1 to 5 engagement leads + snapshots + Test Card 3 (A3 completion time) passed
- [ ] Refinement and rollout to all ~50 staff

## Framework path (selected skills and gateways)

Selected from the 20 skills and 3 subagents in `cursor-for-product-managers` for a client PS delivery already past initial discovery and entering build.

| # | Gateway | Skill / subagent | Status | When it fires |
| --- | --- | --- | --- | --- |
| 0 | Initiative setup | `/setup-initiative` | Done | Folder structure and README configured |
| 1 | Demand and premise check | `/product-diagnostic` | Done (Oct) | Historical record (`diagnostic-principia-registers.md`); commercial & owner gaps now closed |
| 2 | Opportunities and solutions | `/create-opportunities`, `/generate-solutions` | Done (Oct) | Locked design: 2 SharePoint lists + Power Apps canvas in Teams + standard Power Automate flow |
| 3 | Working mock-up | `/build-prototype` | Done (Oct) | `prototype/mock-up.html` and 4 screenshots already shared with Catherine |
| 4 | Stakeholder capture | `/create-interview-snapshots` | Done (16 Dec) + **Later (Jan)** | 16 Dec meeting logged; re-run for Stage 1 and Stage 2 tester sessions |
| 5 | Product requirements | `/create-prd` | **v0.1 Draft (Now)** | Update to v1.0 once Principia sends final questions, mock-up, and answers to §12 open questions |
| 6 | Assumptions and test cards | `/identify-test-assumptions` | **v3 (Now)** | Gate build and rollout on LoFA 1 (privacy/non-delete), LoFA 2 (pivot export), LoFA 3 (Stage 2 completion) |
| 7 | Minimal design brief | `/create-design-brief` | **Optional (17 Dec)** | Run only if Principia's final question set is complex enough to need a field/screen spec before Power Apps build |
| 8 | Task breakdown | `/generate-tasks` | **Phase 1 done (Now)** | Reply `Go` after inputs arrive to expand into atomic build and test sub-tasks |
| 9 | Stage 2 synthesis | `/synthesize-snapshots` | **Later (Mid-Jan)** | After 3 to 5 Stage 2 engagement-lead snapshots exist; drives question trimming in Refinement |
| 10 | Document polish | `/writing-guide` | **Ongoing** | Apply to client-facing PRD revisions, emails, and rollout instructions (keep UK English) |
| All | Planning orchestration | `/initiative-planner` | **Selected (Phase 3/7)** | Resume from PRD -> optional Design Brief -> Tasks -> execution tracking |

### Skills intentionally skipped (and why)

| Skill / subagent | Reason skipped |
| --- | --- |
| `/create-one-pager` | Superseded by the 27 Oct client proposal and 16 Dec verbal / ticket approval |
| `/generate-figma-prompt` | Building directly in Power Apps Canvas inside Teams; static Figma prompts add zero value |
| `/calculate-ice-score` | Billable client PS engagement with an agreed 11 Jan target, not competing in an internal backlog |
| `/analyze-metrics` | No product analytics funnel in v1; judged on binary acceptance criteria and Stage 2 completion time |
| `/product-strategy-review`, `/product-vision-review`, `/okr-sparring-partner`, `/strategy-reviewer` | Company-level product strategy tools; this is single-client PS delivery outside the product work order |
| `/one-on-one-meeting` | Internal people-management workflow, unrelated |
| `/discovery-researcher` | Discovery is complete; only revisit if Stage 2 testing fails and forces a redesign |

## Folder structure

- **[user-interviews/](./user-interviews/)** - Stakeholder notes and Stage 1 / Stage 2 test snapshots
  - `snapshots/` - Individual session snapshots (`/create-interview-snapshots`)
  - `synthesis/` - Cross-session synthesis after Stage 2 (`/synthesize-snapshots`)
  - `transcripts/` - Raw recordings or notes
- **[opportunities/](./opportunities/)** - Opportunity map from October discovery
- **[assumptions/](./assumptions/)** - Assumption logs (`v1`, `v2`, current **`v3`**) and LoFA test cards (`/identify-test-assumptions`)
- **[solutions/](./solutions/)** - Solution explorations (`v1`, `v2`)
- **[design/](./design/)** - Optional minimal design brief once final questions arrive (`/create-design-brief`)
- **[prototype/](./prototype/)** - HTML mock-up (`mock-up.html`) and 4 screen PNGs sent to Catherine
- **[product-analytics/](./product-analytics/)** - Not used for v1
- **[prd/](./prd/)** - Current PRD v0.1, October decision records (`v0` to `v3`), October proposal, and Catherine reply
- **[tasks/](./tasks/)** - Implementation task list (`/generate-tasks`)

## Quick links

- [Working PRD v0.1 (16 Dec 2026)](./prd/prd-skills-matrix-and-coi-register.md)
- [Assumptions and test cards v3](./assumptions/assumptions-principia-registers-v3.md)
- [Parent tasks (Phase 1)](./tasks/tasks-skills-matrix-and-coi-register.md)
- [Requirements meeting snapshot (16 Dec 2026)](./user-interviews/snapshots/snapshot-requirements-meeting-2026-12-16.md)
- [Technical delivery plan (27 Oct 2026)](./delivery-plan.md)
- [Decision record v3 (23 Oct 2026)](./prd/decision-principia-registers-v3.md)
- [October proposal](./prd/client-proposal-registers.md)
- [Prototype screens](./prototype/)

## Historical record (October 2026)

Earlier files (`diagnostic-principia-registers.md`, `research-findings-2026-10-22.md`, `decision-principia-registers-v0` to `v3`, `solutions-principia-registers-v1` and `v2`, `assumptions-principia-registers-v1` and `v2`) stay intact as the audit trail showing why Dataverse, Power Apps Premium, and pay-as-you-go were rejected in favour of standard-connector SharePoint lists + Power Apps + Power Automate.

---
*Configured using the `cursor-for-product-managers` initiative template and skills framework.*
