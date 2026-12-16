# Assumptions: Principia skills matrix and conflicts register

**Topic:** Principia skills matrix and conflicts of interest register  
**Version:** v3  
**Date:** 2026-12-16  
**Target opportunity:** Give Principia's 50 staff two Teams forms that update existing entries in place while keeping records private per person and giving reviewers clean, static Excel/CSV packs for pivot dashboards.  
**Prior version:** [`assumptions-principia-registers-v2.md`](./assumptions-principia-registers-v2.md) (22 October 2026)  
**Source PRD:** [`../prd/prd-skills-matrix-and-coi-register.md`](../prd/prd-skills-matrix-and-coi-register.md) (v0.1 draft, 16 December 2026)

## What changed since v2

| Earlier v2 item | Position on 16 December 2026 |
| --- | --- |
| Unnamed sponsor, no commercial agreement | Resolved. Operational owner is Tom Needham-Bennett (Director of Operations), alongside Catherine Greene (Specialist Advisor). Commercial model is £115/hr ex VAT T&M, confirmed by ticket email reply. |
| F4: Copilot Business SKU check for chat agent | Deferred to later phase. Optional Copilot chat for updating records is now an explicit non-goal for v1. |
| Skills questions unknown | Inputs due 16 or 17 December 2026, along with Principia's spreadsheet mock-up. |
| Ownership continuity after staff leavers | New requirement raised by Tom: app, flow, and lists must be owned by a dedicated service account with Principia co-owners. |
| Export shape assumed tall (`Name, Question, Answer, Details, Last updated`) | New risk: PRD §7 says the list layout follows Principia's existing spreadsheet mock-up. Must check whether that mock-up is wide or tall before building. |

## Story map snapshot

- **Actors:** Principia employee (~50 staff), Designated reviewer (2 to 3 named people, plus Catherine and Tom in Stage 1), Pro Drive builder / service account.
- **Key steps:**
  1. Employee opens the Teams app (or browser URL) and picks **My Skills** or **My Conflicts of Interest**.
  2. App loads only that employee's existing entries.
  3. Employee edits an answer, adds a new company, marks an ended interest, or clicks "Nothing to declare" (only shown when no current interest exists).
  4. Power Automate flow updates the existing SharePoint item or creates a new item with locked item-level permissions (no delete for staff).
  5. Reviewer opens the list or reviewer view for one person, exports a static copy, pastes onto data tabs in Principia's Excel workbook, and refreshes pivot tables without cleaning columns.

## Assumption log

| ID | Category | Assumption | Evidence | Importance | Evidence known | LoFA |
| --- | --- | --- | --- | --- | --- | --- |
| A1 | Feasibility | SharePoint item-level permissions and a custom Edit-without-Delete role stop Account B from seeing Account A's rows (in the app, by direct link, and in search, including right after create) and stop staff from deleting ended interests. | Microsoft docs checked 23 Oct; untested in Principia's tenant. | High | Weak | **Yes (LoFA 1)** |
| A2 | Feasibility / Usability | A static export (Export to CSV or flow-generated copy, not SharePoint's live `query.iqy`) matches Principia's mock-up and refreshes Principia's pivot workbook with zero column cleaning, even after a question is added or removed (FR-15). | Agreed in Oct email, but Principia's spreadsheet mock-up has not been inspected yet. | High | Weak | **Yes (LoFA 2)** |
| A3 | Usability / Desirability | Stage 2 engagement leads (including less technical users) can complete both forms unaided in an acceptable time and edit an existing row without creating duplicates. | Zero end-user observation so far; PRD flags questionnaire length as top risk. | High | Weak | **Yes (LoFA 3)** |
| A4 | Feasibility / Viability | The final Power Apps canvas app and every linked Power Automate flow stay on standard connectors under Principia's existing M365 licences, with zero new per-user fees. | Checked in docs 23 Oct; Principia tenant SKUs and final flow design not yet verified live. | High | Medium | Tracked gate |
| A5 | Feasibility | Matching records internally by Entra identity while exposing `Name` only in views and exports (FR-14) prevents duplicate rows and name collisions without showing email columns. | Standard SharePoint/Power Automate pattern; needs design verification before build. | Medium | Medium | Tracked gate |
| A6 | Viability | A dedicated service account with named Principia co-owners can own the lists, flow, and canvas app cleanly under Principia's Conditional Access / MFA policies. | Not yet checked against Principia's CA and licence setup (`35-clients/principia-advisory`). | Medium | Weak | Tracked gate |
| A7 | Ethical / Compliance | Keeping ended conflict entries indefinitely until Principia confirms its internal records retention rule does not breach Principia's staff privacy policy. | Customer privacy notice checked Oct 2026; internal staff retention rule still open. | Medium | Weak | Open question |

## Assumption map summary

- **LoFA (max 3):** **A1** (permission isolation and non-deletable interests), **A2** (static export and schema compatibility with Principia's pivot workbook), **A3** (Stage 2 engagement-lead completion time and edit flow).
- **Pre-build technical gates (must pass alongside LoFA 1):** **A4** (Standard licence badge + every flow checked for standard connectors only) and **A6** (service account ownership under Principia CA/licensing).

## Test cards

### Test card 1: A1 (Item permissions and non-deletable ended interests)

- **Assumption:** Account B sees zero of Account A's skills or interests rows (in Teams, browser, direct SharePoint item URL, and SharePoint search, both during and after creation), and Account A cannot delete an ended interest.
- **Simulation:** Two standard test accounts (Account A and Account B) in the Staff group plus one Reviewer account against the live Principia SharePoint lists and Power App.
- **Method:** Account A submits one skill and one interest, then marks the interest ended and attempts to delete it via both the app and direct SharePoint item URL. Account B attempts to open Account A's rows via the app, direct item URL, and SharePoint search during and after flow execution. Reviewer views both accounts' rows.
- **Audience:** James Stock (running two test accounts + reviewer account before inviting Catherine and Tom).
- **Sample and window:** 2 staff test accounts + 1 reviewer account, before 11 January 2027 (pre-Stage 1 gate).
- **Success criteria:** 0 of 2 cross-user reads succeed across form, URL, and search; 0 of 1 staff delete attempts succeed; 2 of 2 accounts visible to the reviewer.
- **Next if pass/fail:** Pass -> open Stage 1 to Catherine and Tom. Fail -> move item creation inside an owner-connection flow that sets permissions before returning, or tighten SharePoint custom role; re-test before any client user logs in.

### Test card 2: A2 (Static export and pivot workbook refresh)

- **Assumption:** Downloading the static export from both lists and pasting into Principia's Excel pivot workbook refreshes all pivots with zero manual column edits, and stays unlinked from live SharePoint data; adding or removing one question does not break the sheet shape.
- **Simulation:** Sample populated Skills and Interests lists exported via CSV (or flow-generated static copy), pasted into Principia's real pivot workbook, then re-exported after adding and removing one test question.
- **Method:** Live walkthrough with Catherine Greene and Tom Needham-Bennett during Stage 1 testing. Confirm editing a cell in the downloaded spreadsheet does not change SharePoint.
- **Audience:** Catherine Greene and Tom Needham-Bennett.
- **Sample and window:** 2 reviewers, 1 workbook, 2 export cycles (baseline + after 1 question change), week of 11 January 2027.
- **Success criteria:** 2 of 2 exports paste and refresh pivots with 0 column renames or cleans; 0 live-link updates written back to SharePoint; 1 of 1 question additions preserves fixed column headings.
- **Next if pass/fail:** Pass -> proceed to Stage 2. Fail -> reconcile tall vs wide schema or adjust export view/flow before Stage 2.

### Test card 3: A3 (Stage 2 engagement-lead completion and usability)

- **Assumption:** Engagement leads (including people who find new tools harder) can open both forms in Teams, complete them, return to edit one answer without creating a duplicate, and rate completion time as acceptable.
- **Simulation:** Stage 2 pilot with 1 to 5 engagement leads chosen by Tom, using the live Teams app with final questions.
- **Method:** Unassisted completion of both forms plus one deliberate edit to an existing entry, followed by a brief feedback check (and optional screen-share observation of 1 or 2 leads). Record each session as a snapshot in `user-interviews/snapshots/`.
- **Audience:** 1 to 5 Principia engagement leads selected by Tom Needham-Bennett.
- **Sample and window:** Target 5 testers, week following 11 January 2027 (5 business days).
- **Success criteria:** At least 4 of 5 testers complete both forms and 1 edit with 0 duplicate rows created, and report acceptable completion time.
- **Next if pass/fail:** 4+ of 5 pass -> apply minor wording tweaks and roll out to all ~50 staff. 2 to 3 of 5 pass or time flagged too long -> trim or simplify questions in Refinement stage and re-check with 2 testers. 0 to 1 of 5 pass -> stop rollout and redesign form flow before opening to staff.

## Results and decisions

- Pending Principia's question list and spreadsheet mock-up (due 16 or 17 December 2026) and ticket approval reply.
- Record pass/fail outcomes here as each test card runs.

## Next steps

- [ ] Inspect Principia's question list and spreadsheet mock-up as soon as received (resolves A2 schema shape).
- [ ] Run tenant licence check and service-account CA check (gates A4 and A6) before build.
- [ ] Run Test Card 1 (A1) before granting Stage 1 access on 11 January 2027.
- [ ] Run Test Card 2 (A2) with Catherine and Tom in Stage 1.
- [ ] Run Test Card 3 (A3) with Stage 2 engagement leads and capture snapshots.
