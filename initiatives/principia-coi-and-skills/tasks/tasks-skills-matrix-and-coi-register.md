# Tasks: Principia skills matrix and conflicts of interest register

**Source PRD:** [`../prd/prd-skills-matrix-and-coi-register.md`](../prd/prd-skills-matrix-and-coi-register.md) (v0.1 draft, 16 December 2026)  
**Assumptions and gates:** [`../assumptions/assumptions-principia-registers-v3.md`](../assumptions/assumptions-principia-registers-v3.md)  
**Technical reference:** [`../delivery-plan.md`](../delivery-plan.md) · [`../prd/decision-principia-registers-v3.md`](../prd/decision-principia-registers-v3.md)  
**Status:** Phase 1 parent tasks only. Sub-tasks are not written yet. Reply **Go** to expand into atomic sub-tasks (best done once Principia sends the final question list and spreadsheet mock-up on 16 or 17 December 2026).  
**Build target:** Principia Advisory Microsoft 365 tenant (`35-clients/principia-advisory/AGENTS.md` in Supporting Data), by **11 January 2027**.

## Relevant files and tenant components

### Principia M365 tenant components (to build and verify)

- **Service account and co-owners** (Entra ID / M365): Dedicated owner for the SharePoint lists, Power Automate flow(s), and Power Apps canvas app, with named Principia co-owners.
- **SharePoint site and custom permission level**: Hosts the two lists; custom role (Edit without Delete, no Share) for Staff; Reviewer / Full Control group for designated reviewers (and optional Skills-only reviewer group).
- **SharePoint list: Skills**: Stores per-person skill answers keyed internally on user identity, with locked reviewer export view (`Name, Question, Answer, Details, Last updated`, or reconciled against Principia's mock-up).
- **SharePoint list: Conflicts of Interest**: Stores one row per company plus single-row "Nothing to declare" confirmation (`Name, Company, Role, Status, Last updated, Notes`).
- **Power Automate flow(s)**: Standard connectors only; creates or updates existing entries without duplicates (FR-04), enforces item-level permissions without a read-leak gap (FR-11), blocks staff deletion (FR-09), and handles optional stale-entry reminders (FR-16, if confirmed).
- **Power Apps canvas app (Teams + browser)**: Home screen with **My Skills** and **My Conflicts of Interest**, pre-loaded existing answers (FR-03), conditional details boxes (FR-06), "Nothing to declare" toggle hidden when a current interest exists (FR-10), and reviewer single-person combined view (FR-12).

### Project tracking and verification files (this initiative pack)

- `initiatives/principia-coi-and-skills/prd/prd-skills-matrix-and-coi-register.md`: Approved requirements baseline and open questions.
- `initiatives/principia-coi-and-skills/assumptions/assumptions-principia-registers-v3.md`: LoFA test cards (A1, A2, A3) and pass/fail results log.
- `initiatives/principia-coi-and-skills/design/`: Optional minimal design brief if needed once final questions arrive.
- `initiatives/principia-coi-and-skills/user-interviews/snapshots/`: Stage 1 and Stage 2 tester observation snapshots.
- `35-clients/principia-advisory/` (in `Github-SupportingData`): Tenant connection, CA/licensing context, and handover documentation once live.

### Notes

- **Build via code and CLI wherever possible:** Prefer scripted, repeatable provisioning via CLI over manual browser clicks, using the verified Principia M365 CLI connection (`principia`, via `Switch-M365Connection.ps1 principia`, verifying `m365 status` shows `JStock_jit@principia-advisory.com`; details in `35-clients/principia-advisory/connections.yaml`).
  - Use **CLI for Microsoft 365 (`m365`)** (and PowerShell / Graph / SharePoint REST) to check licences, create security groups, provision the SharePoint site/lists/columns/locked export views, create the custom Edit-without-Delete permission level, lock list permissions, and run repeatable automated verification tests (Test Card 1).
  - Use **Power Platform CLI (`pac`)** and versioned source/JSON definitions where practical to inspect environments, verify standard-only connectors, package/export the Power Apps canvas app and Power Automate flows as a clean solution, and keep changes auditable across Refinement (FR-15).
  - Fall back to Power Apps / Power Automate Studio UI only for visual layout or connector steps that cannot be authored cleanly via CLI/code, and export the solution artefact afterwards so the tenant state is backed up.
  - Keep any provisioning or test scripts in a small versioned script folder (either inside this initiative or a sibling `GitHub-Repos/10 Projects/` delivery folder once sub-tasks expand).
- Core build must use **standard connectors only** (no Dataverse, no premium connectors, no Managed Environment, no live Excel `query.iqy` link).
- Do not open Stage 1 to Catherine and Tom until Test Card 1 (A1: two-account privacy + non-delete check) and the Standard licence check pass.
- Commercial billing: time and materials at £115/hr ex VAT; track hours and check in at milestone thresholds.

## Tasks

- [ ] 0.0 Create feature branch and set up CLI/script workspace (switch and verify `m365` connection `principia` -> `JStock_jit@principia-advisory.com`, confirm `pac` CLI availability if using Power Platform solution packaging)
- [ ] 1.0 Complete commercial approval, receive Principia inputs, and lock open questions (ticket + £115/hr email, question spreadsheet, list mock-up, tall-vs-wide schema reconciliation, service account co-owner, FR-16 reminder decision)
- [ ] 2.0 Verify Principia tenant licences, provision the service account, and script SharePoint lists, views, and custom permissions via CLI (`m365` / Graph / SharePoint REST: Standard licence check, security groups, Edit-without-Delete custom role, closed list defaults, locked static export views)
- [ ] 3.0 Build and export Power Automate flow(s) for upsert, item-level permission locking, and non-duplicate enforcement (standard connectors only; internal Entra user key with Name-only export view; script/template-driven where possible; optional FR-16 reminder if confirmed)
- [ ] 4.0 Build, package, and publish the Power Apps canvas app in Microsoft Teams and web browser (Home, My Skills with combined/conditional fields, My Conflicts of Interest with Ended status and conditional Nothing to Declare, Reviewer single-person view; export solution backup via `pac` / CLI where supported)
- [ ] 5.0 Run pre-release security, licence, and export gates (scripted + manual Test Card 1 two-account privacy and non-delete check, Standard badge + every linked flow audit via CLI/Studio, static export check)
- [ ] 6.0 Run Stage 1 testing (Catherine and Tom), Stage 2 pilot (engagement leads), refinement (scripted question/schema updates for FR-15), and firm-wide rollout (Test Cards 2 and 3, pivot workbook verification, final access groups, handover notes)

---

**Next step:** Review these parent tasks and reply **Go** when ready to generate the atomic sub-tasks (ideally right after Principia's question list and spreadsheet mock-up arrive on 16 or 17 December 2026).
