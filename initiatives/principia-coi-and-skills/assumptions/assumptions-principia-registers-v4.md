# Assumptions: Principia skills matrix and conflicts register

**Topic:** Principia skills matrix and conflicts of interest register  
**Version:** v4  
**Date:** 2026-12-18  
**Target opportunity:** Give Principia's 50 staff two Teams forms that update existing entries in place while keeping records private per person, keeping expired conflicts out of default outputs, and giving reviewers clean static CSV packs for pivot dashboards.  
**Prior version:** [`assumptions-principia-registers-v3.md`](./assumptions-principia-registers-v3.md) (16 December 2026, preserved intact)  
**Source PRD:** [`../prd/prd-skills-matrix-and-coi-register.md`](../prd/prd-skills-matrix-and-coi-register.md) (v1.0 approved, 18 December 2026)

## What changed since v3

| Earlier v3 item | Position on 18 December 2026 |
| --- | --- |
| Ticket approval and questionnaire inputs pending | **Resolved.** Tom Needham-Bennett signed off in writing on 18 December and sent the 44-question Skills + 12-field Conflicts workbook. |
| Flow-based item-permission breaking + custom role | **Simplified.** Using native SharePoint item-level permissions (read/edit only items created by the user) paired with `Contribute` minus `Delete Items`, with Power Apps patching directly as the signed-in user. Eliminates the post-create read-leak gap and avoids per-item ACL sprawl. |
| Wide vs tall Skills mock-up unknown | **Confirmed wide mock-up.** Stored and exported tall (`Skills Answers`) driven by a `Skills Questions` catalogue list so FR-15 works without rebuilding. |
| Scale/delegation not highlighted | **New gate (A8).** 50 staff x 44 questions = 2,200 rows, exceeding Power Apps' 2,000-row non-delegable limit. Requires indexed `UserKey` with delegable `=` filtering. |
| Multi-select pivot behaviour not checked | **Folded into LoFA 2 (A2).** `SK-23` (Sectors, 18), `SK-39` (Regions, 9), `SK-43`, and `SK-44` (Months, 12) are multi-select; must verify whether semicolon-joined cells work in Principia's pivot workbook or need 1 row per selected option. |
| Conflicts schema assumed 6 simple columns | **Expanded.** Conflicts workbook has 9 per-organisation fields (4 with `Yes / No / Don't know` + details) plus `Principia email` (kept, auto-filled). Default reviewer export filters out `Ended` rows. |

## Story map snapshot

- **Actors:** Principia employee (~50 staff), Designated reviewer (2 to 3 named people, plus Catherine and Tom in Stage 1), Pro Drive builder / service account.
- **Key steps:**
  1. Employee opens the Teams app (or browser URL) and picks **My Skills** or **My Conflicts of Interest**.
  2. App loads only that employee's existing entries using a delegable `UserKey = Lower(User().Email)` filter.
  3. On **My Skills**, employee steps through the 9 sections (1 to 11 questions per page), editing answers and clicking save (patched directly to `Skills Answers`).
  4. On **My Conflicts of Interest**, employee answers `No` to confirm `Nothing to declare`, or clicks `+ Add another organisation` (no cap) to add/edit entries, or marks an expired entry `Ended`.
  5. Reviewer opens `Export - Skills` or `Export - Active Conflicts` (which excludes `Ended` rows; `Export - All Conflicts` keeps history), clicks **Export to CSV**, pastes onto data tabs in Principia's Excel workbook, and refreshes pivot tables without cleaning columns.

## Assumption log

| ID | Category | Assumption | Evidence | Importance | Evidence known | LoFA |
| --- | --- | --- | --- | --- | --- | --- |
| A1 | Feasibility | Native SharePoint item-level permissions (`read/edit own`) plus `Contribute` minus `Delete Items` stop Account B from seeing Account A's rows (in app, direct URL, and search) and stop staff from deleting ended conflicts, while Reviewers (`Full Control`) see all rows and can permanently delete errored/expired records. | Standard SharePoint feature; untested in Principia's tenant. | High | Weak | **Yes (LoFA 1)** |
| A2 | Feasibility / Usability | Static **Export to CSV** from the locked views (`Skills Answers` tall + `Active Conflicts` filtered) refreshes Principia's real Excel pivot workbook with zero manual column cleaning, handles the 4 multi-select questions cleanly (Sectors, Regions, Months), and keeps fixed headings after adding/removing 1 question. | Confirmed tall export in 18 Dec email; Principia's pivot workbook has not been inspected yet. | High | Weak | **Yes (LoFA 2)** |
| A3 | Usability / Desirability | Stage 2 engagement leads (including less technical users) can complete the 44-question 9-section skills form and conflicts form unaided in an acceptable time, and edit an existing row without creating duplicates. | Zero end-user observation so far; 44 questions (29 with conditional details) carries real fatigue risk. | High | Weak | **Yes (LoFA 3)** |
| A4 | Feasibility / Viability | Canvas app badge reads `Standard`, every linked flow uses standard connectors only, and Principia has (or approves) 1 M365 seat for the dedicated service account. | Docs checked; Principia tenant spare licences not yet queried live. | High | Medium | Tracked gate |
| A6 | Viability | The dedicated service account with named Principia co-owners can own the app, lists, and any flow under Principia's Conditional Access / MFA policies without breaking. | Not yet checked against Principia's CA policies (`35-clients/principia-advisory/connections.yaml`). | Medium | Weak | Tracked gate |
| A7 | Ethical / Compliance | Keeping `Ended` conflict rows hidden from the default export view until Principia confirms its internal records retention rule does not breach Principia's staff privacy policy. | Internal staff retention rule still open. | Medium | Weak | Open question |
| A8 | Feasibility | Indexing `UserKey` (and unique `AnswerKey`) in `Skills Answers` keeps Power Apps strictly delegable above 2,000 rows (50 x 44 = 2,200) and blocks duplicates at the list layer with zero delegation warnings. | Standard Power Apps / SharePoint pattern; must verify zero delegation warnings in Studio. | High | Medium | Tracked gate |

## Assumption map summary

- **LoFA (max 3):** **A1** (native item-level permissions + non-delete + reviewer hard delete), **A2** (CSV export + multi-select pivoting + fixed headings in Principia's pivot workbook), **A3** (Stage 2 engagement-lead completion time on 44-question form).
- **Pre-build / pre-release technical gates:** **A4** (Standard badge + service-account licence), **A6** (service-account CA/MFA compatibility), **A8** (zero delegation warnings + unique `AnswerKey`).

## Test cards

### Test card 1: A1 (Item-level permissions, non-delete, and reviewer delete)

- **Assumption:** Account B sees 0 of Account A's skills or conflicts rows across Teams, browser, direct SharePoint item URL, and SharePoint search; Account A cannot delete an ended conflict; a Reviewer sees both accounts and can permanently delete a test row.
- **Simulation:** Two standard test accounts (Account A and Account B) in the Staff group plus one Reviewer account (`Full Control`) against the live Principia lists and Power App.
- **Method:** Account A saves one skill and two conflicts, marks one conflict `Ended`, and attempts to delete it via the app and direct SharePoint REST/URL. Account B attempts to open Account A's rows via the app, direct SharePoint item URL, `m365`/REST query, and SharePoint search. Reviewer views all rows, confirms `Export - Active Conflicts` hides the `Ended` row, and deletes one test row.
- **Audience:** James Stock (before inviting Catherine and Tom).
- **Sample and window:** 2 staff test accounts + 1 reviewer account, before 11 January 2027 (pre-Stage 1 gate).
- **Success criteria:** 0 of 2 cross-user reads succeed across form, URL, and search; 0 of 1 staff delete attempts succeed; 2 of 2 accounts visible to Reviewer; 1 of 1 `Ended` rows hidden from `Export - Active Conflicts`; 1 of 1 Reviewer hard deletes succeeds.
- **Next if pass/fail:** Pass -> open Stage 1 to Catherine and Tom. Fail -> verify SharePoint list `ReadSecurity=2`, `WriteSecurity=2`, Staff role has `DeleteListItems` unchecked, and Power Apps patches as signed-in user (not an owner connection); re-test before inviting anyone.

### Test card 2: A2 (Static CSV export, multi-selects, and pivot workbook refresh)

- **Assumption:** Downloading **Export to CSV** from `Export - Skills` and `Export - Active Conflicts` and pasting into Principia's Excel pivot workbook refreshes all pivots with 0 manual column edits, satisfies Principia's needs on the 4 multi-select questions, and keeps fixed headings after adding and removing 1 question in `Skills Questions`.
- **Simulation:** Populated test rows (including multi-selects for Sectors, Regions, Months, and 1 `Ended` conflict) exported via **Export to CSV**, pasted into Principia's real pivot workbook, then re-exported after adding and retiring 1 test row in `Skills Questions`.
- **Method:** Live walkthrough with Catherine Greene and Tom Needham-Bennett during Stage 1. Confirm editing a cell in the downloaded CSV/Excel does not update SharePoint.
- **Audience:** Catherine Greene and Tom Needham-Bennett.
- **Sample and window:** 2 reviewers, 1 workbook, 2 export cycles (baseline + after 1 question change), week of 11 January 2027.
- **Success criteria:** 2 of 2 exports paste and refresh pivots with 0 column renames; 0 live-link updates written back to SharePoint; 1 of 1 question changes preserves fixed headings; 4 of 4 multi-select questions pivot cleanly (or switch to 1-row-per-option pattern before Stage 2).
- **Next if pass/fail:** Pass -> proceed to Stage 2. Fail on multi-selects -> switch those 4 questions to 1 row per selected option in `Skills Answers` (or add a lightweight CSV export flow) and re-test.

### Test card 3: A3 (Stage 2 engagement-lead completion on 44-question form)

- **Assumption:** Engagement leads (including colleagues who find new tools harder) can complete the 9-section 44-question skills form and conflicts form unaided, return to edit one answer without creating a duplicate, and report acceptable completion time.
- **Simulation:** Stage 2 pilot with 1 to 5 engagement leads chosen by Tom, using the live Teams app.
- **Method:** Unassisted completion of both forms plus one deliberate edit to an existing skill and one added/ended test conflict, followed by brief feedback (observe 1 to 2 leads if available). Record each session as a snapshot in `user-interviews/snapshots/`.
- **Audience:** 1 to 5 Principia engagement leads selected by Tom Needham-Bennett.
- **Sample and window:** Target 5 testers, week following 11 January 2027 (5 business days).
- **Success criteria:** At least 4 of 5 testers complete both forms and 1 edit with 0 duplicate rows created, and report acceptable completion time.
- **Next if pass/fail:** 4+ of 5 pass -> toggle off any unwanted questions in `Skills Questions` and roll out to all ~50 staff. 2 to 3 of 5 pass or time flagged too long -> trim questions/sections in Refinement and re-check with 2 testers. 0 to 1 of 5 pass -> stop rollout and simplify form flow before opening to staff.

## Results and decisions

- 22 Dec 2026: Principia had no spare paid M365 seat. James confirmed the dedicated service-account licence is **Microsoft 365 Business Basic at £64.60 per annum**. Staff stay on existing Premium or F3 seats. The seat was purchased and assigned to `svc-registers@principia-advisory.com` (`O365_BUSINESS_ESSENTIALS`, mailbox present).
- 22 Dec 2026: Private communication site `https://principiaadv.sharepoint.com/sites/SkillsAndConflicts` is live (language 1033). Three lists, `Contribute - No Delete`, item-level security on Skills Answers and Conflicts of Interest, and 44 seeded questions passed `Test-PrincipiaRegisters.ps1`. SharePoint refuses unique `AnswerKey` values on a list with `ReadSecurity=2` / `WriteSecurity=2`, so duplicate prevention sits in the canvas app Patch-by-`AnswerKey` path and in Test Card 1 re-save.
- 22 Dec 2026: James added PowerApps Service and Azure Resource Manager on `ProDrive-Ops-CLI` and granted Principia admin consent. `m365 pp environment list --asAdmin` now works. Default environment protection level is Basic.
- 22 Dec 2026: Flows and the canvas app will not use the Microsoft Entra ID connector. It is Standard, but it asks for directory write consent and Microsoft documents MFA Conditional Access as a known break. `Staff Directory` and `App Reviewers` are synced from the Entra groups by the provision script. FR-16 still watches `Skills Answers` only until Tom confirms Conflicts.
- 22 Dec 2026: Canvas app `Principia Skills & Conflicts` (`600d8284-3c76-4ef1-8a99-5da7768c3b48`) published unshared. Owner reopen restored saved skills and a conflict organisation, then accepted an edit. FR-16 and FR-17 remain Off. Test Card 1 still needs the two staff test accounts.

## Next steps

- [x] Run tenant licence check and service-account CA check via `m365` (gates A4 and A6). Done 22 Dec 2026.
- [x] Confirm Principia's default Power Platform environment is not a Managed Environment (gate A4). Done 22 Dec 2026: default environment protection level Basic.
- [ ] Verify zero delegation warnings (gate A8) and that a re-save Patches the existing `AnswerKey` row.
- [ ] Run Test Card 1 (A1) before granting Stage 1 access on 11 January 2027.
- [ ] Run Test Card 2 (A2) with Catherine and Tom in Stage 1 (including multi-select pivot check).
- [ ] Run Test Card 3 (A3) with Stage 2 engagement leads and capture snapshots.
