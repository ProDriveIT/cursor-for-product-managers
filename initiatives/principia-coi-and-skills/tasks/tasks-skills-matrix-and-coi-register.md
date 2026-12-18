# Tasks: Principia skills matrix and conflicts of interest register

**Source PRD:** [`../prd/prd-skills-matrix-and-coi-register.md`](../prd/prd-skills-matrix-and-coi-register.md) (v1.1 approved, 18 December 2026)  
**Parsed inputs:** [`../inputs/questionnaires-2026-12-18.md`](../inputs/questionnaires-2026-12-18.md) · [`Skills & conflicts questionnaires.xlsx`](../inputs/Skills%20&%20conflicts%20questionnaires.xlsx)  
**Assumptions and gates:** [`../assumptions/assumptions-principia-registers-v4.md`](../assumptions/assumptions-principia-registers-v4.md)  
**Technical reference:** [`../delivery-plan.md`](../delivery-plan.md) · [`../prd/decision-principia-registers-v3.md`](../prd/decision-principia-registers-v3.md)  
**Status:** Phase 2 expanded (atomic sub-tasks). Ready to execute.  
**Build target:** Principia Advisory Microsoft 365 tenant (`35-clients/principia-advisory/AGENTS.md` in Supporting Data), ready for Stage 1 testing by **Monday 11 January 2027**.

## Relevant files and tenant components

### Principia M365 tenant components (to provision and verify)

- **Service account and co-owners** (Entra ID / M365): Dedicated owner for the SharePoint site/lists, Power Apps canvas app, and any optional flow, with named Principia co-owners.
- **Entra security groups**: Staff group (~50 users), Reviewers group (2 to 3 named people), and optional Skills-only reviewer group.
- **SharePoint site and custom permission level**: Dedicated private team/communication site (or existing HR/Ops site) with custom role `Contribute - No Delete` (`Contribute` minus `DeleteListItems` and `DeleteVersions` if appropriate, no Share).
- **SharePoint list: `Skills Questions`**: Catalogue of the 44 questions across 9 sections (`QuestionKey`, `Section`, `SortOrder`, `QuestionText`, `AnswerType`, `Options`, `Active`).
- **SharePoint list: `Skills Answers`**: Tall list (`AnswerKey` unique indexed, `UserKey` indexed, `StaffName`, `QuestionKey` indexed, `Section`, `Question` multi-line plain, `Answer`, `Details`, `LastUpdated`). Native item-level permissions (`ReadSecurity=2`, `WriteSecurity=2`).
- **SharePoint list: `Conflicts of Interest`**: One row per organisation (`Title`/`Organisation`, `UserKey` indexed, `StaffName`, `PrincipiaEmail`, `Status`, `DateEnded`, `OrganisationType`, `RoleAtOrg`, `DateBegan`, `ExpectedDuration`, 4x `Yes/No/Don't know` + 4x `Details`, `LastUpdated`). Native item-level permissions (`ReadSecurity=2`, `WriteSecurity=2`).
- **Power Apps canvas app (Teams + browser)**: 4 screens (`Home`, `My Skills` paged across 9 sections, `My Conflicts of Interest` list + add/edit form + `+ Add another organisation`, `Reviewer` single-person combined view). Patches directly as signed-in user (standard SharePoint connector).
- **Scheduled Power Automate flows (FR-16 & FR-17)**: Two standard-connector flows owned by the dedicated service account (SharePoint + Office 365 Outlook + Recurrence + Office 365 Groups/Entra): (1) 1st-of-month availability summary (`SK-42`, `SK-43`, `SK-44`, no project data in v1), and (2) 3-month (90-day) stale-entry reminder with deduplication. Keep both **turned off** until Stage 2 / rollout so nobody gets emailed early.

### Project tracking and script files

- `initiatives/principia-coi-and-skills/scripts/` (create in Task 2.0): PowerShell/`m365` provisioning script, `skills-questions-seed.json`, and automated permission-verification script.
- `initiatives/principia-coi-and-skills/prd/prd-skills-matrix-and-coi-register.md`: Approved PRD v1.0 baseline.
- `initiatives/principia-coi-and-skills/assumptions/assumptions-principia-registers-v4.md`: LoFA test cards (A1, A2, A3) and results log.
- `initiatives/principia-coi-and-skills/user-interviews/snapshots/`: Stage 1 and Stage 2 tester observation snapshots.
- `35-clients/principia-advisory/` (in `Github-SupportingData`): Tenant connection (`connections.yaml`), CA/licensing context, and handover note once live.

### Notes

- **Code and CLI first:** Use `Switch-M365Connection.ps1 principia` and verify `m365 status` shows `JStock_jit@principia-advisory.com`. Script SharePoint provisioning, seeding, and verification via `m365` / Graph / SharePoint REST. Use `pac` CLI where supported to inspect environments and export the canvas app backup.
- **No flow-based ACL breaking:** Because Power Apps patches directly as the signed-in user, native SharePoint item-level permissions (`ReadSecurity=2`, `WriteSecurity=2`) plus `Contribute - No Delete` eliminate the post-create read-leak gap cleanly.
- **Standard connectors only:** No Dataverse, no premium connectors, no Managed Environment, no live Excel `query.iqy` link.
- **Commercial billing:** T&M at £115/hr ex VAT; log time against the Autotask ticket and check in with Tom if approaching the 2 to 3 day estimate.

## Tasks

- [ ] 0.0 Prepare workspace and verify CLI connections
  - [ ] 0.1 Confirm `c:\work\cursor-for-product-managers` is on `main` (or create a working branch if preferred for build scripts) and create `initiatives/principia-coi-and-skills/scripts/`
  - [ ] 0.2 Run `Switch-M365Connection.ps1 principia` and verify `m365 status` returns `JStock_jit@principia-advisory.com`
  - [ ] 0.3 Verify SharePoint admin/write token scope works on `https://principiaadv-admin.sharepoint.com/` (e.g. `m365 spo site list --output table`)
  - [ ] 0.4 Check whether Power Platform CLI (`pac`) is installed locally (`pac help`); if missing, install via `winget install Microsoft.PowerAppsCLI` or note fallback to Power Apps Maker portal `.msapp` / `.zip` export
  - [ ] 0.5 Record the Autotask ticket number in `README.md` once raised/linked

- [x] 1.0 Complete commercial approval and receive Principia inputs *(3 minor replies tracked below; do not block Task 2.0)*
  - [x] 1.1 Receive Tom Needham-Bennett's written T&M sign-off (£115/hr ex VAT) and 11 January 2027 target confirmation (done 18 Dec 2026)
  - [x] 1.2 Archive `Skills & conflicts questionnaires.xlsx` in `inputs/` and parse into `inputs/questionnaires-2026-12-18.md` (done 18 Dec 2026)
  - [x] 1.3 Promote PRD to v1.0 and assumptions to v4 reflecting 3-list design, tall Skills export, `Principia email` kept on Conflicts, and native item-level permissions (done 18 Dec 2026)
  - [x] 1.4 Send reply to Tom answering his 2 conflicts questions and asking the 3 open points (done 18 Dec 2026)
  - [x] 1.5 Record Tom's 18 Dec inline replies: co-owners/reviewers = Tom Needham-Bennett & Clive Garfield; visibility notice (FR-18); 1st-of-month availability email (FR-17) + 3-month stale-entry reminder (FR-16); tall layout & `SK-12` accepted; PRD promoted to v1.1 (done 18 Dec 2026)
  - [ ] 1.6 *(Quick follow-up; does not block build)* Confirm with Tom: (a) whether a seniority question is still wanted or dropped (he pasted the visibility notice under that bullet), (b) whether the 3-month reminder covers availability/skills only or also conflicts, and (c) whether to add a short IT-support phrase to the visibility notice

- [ ] 2.0 Verify tenant licences, set up service account, and script SharePoint lists/permissions via CLI
  - [ ] 2.1 Query Principia's subscribed SKUs via `m365` / Graph (`subscribedSkus`) to confirm Business Premium/Basic coverage for staff and check whether 1 spare M365 seat exists for the dedicated service account (gate A4)
  - [ ] 2.2 Check existing Principia service accounts and Conditional Access exclusion/MFA rules (`35-clients/principia-advisory/connections.yaml` `ops_ca_exclude_group_id`) so the service account can own the app without CA lockouts (gate A6)
  - [ ] 2.3 Check Power Platform environments via `pac env list` (or Maker portal) to confirm the default environment is **not** a Managed Environment (gate A4)
  - [ ] 2.4 Create (or confirm) the dedicated service account (e.g. `svc-registers@principia-advisory.com`), assign licence, store credentials in Pro Drive's password vault / IT Glue per SOP, and check if an existing spare seat avoids extra cost
  - [ ] 2.5 Create Entra security groups via `m365 entra group add` (or Graph / reuse): `sg-Principia-Registers-Staff` and `sg-Principia-Registers-Reviewers` (plus `sg-Principia-Registers-SkillsReviewers` only if requested); add test accounts + Tom Needham-Bennett, Clive Garfield (and Catherine Greene for Stage 1 testing only; remove Catherine from Reviewers before rollout unless Tom adds her to the notice)
  - [ ] 2.6 Choose or create a dedicated private SharePoint site via `m365 spo site add` (e.g. `https://principiaadv.sharepoint.com/sites/SkillsAndConflicts`), owned by the service account and `JStock_jit` during build (no public "Everyone except external users" access)
  - [ ] 2.7 Generate `scripts/skills-questions-seed.json` from `inputs/Skills & conflicts questionnaires.xlsx` with the 44 questions, 9 sections, typo fixes (`practical/`, `should`), split South Asia / East Asia regions (9 options), 18 sectors, 12 months, and `SK-12` as `YN_Details`
  - [ ] 2.8 Write and run `scripts/Provision-PrincipiaRegisters.ps1` using `m365 spo` / SharePoint REST to:
    - Create custom permission level `Contribute - No Delete` (copy of `Contribute` with `DeleteListItems` removed, `ManagePermissions` off)
    - Create `Skills Questions` list with all 7 columns (`QuestionKey` indexed + unique); grant Staff `Read`, Reviewers `Full Control`
    - Create `Skills Answers` list with all 9 columns (`AnswerKey` indexed + unique, `UserKey` indexed, `QuestionKey` indexed, `Question` plain multi-line text so `SK-13` does not truncate); set `ReadSecurity=2`, `WriteSecurity=2`; grant Staff `Contribute - No Delete`, Reviewers `Full Control`
    - Create `Conflicts of Interest` list with all 19 columns (`UserKey` indexed, `Status` indexed); set `ReadSecurity=2`, `WriteSecurity=2`; grant Staff `Contribute - No Delete`, Reviewers `Full Control`
    - Seed the 44 rows into `Skills Questions` idempotently from `skills-questions-seed.json`
    - Create locked reviewer views: `Export - Skills` (Name, Section, Question, Answer, Details, Last updated), `Export - Active Conflicts` (filter `Status Neq Ended`, all export columns without `UserKey`), and `Export - All Conflicts` (no filter, includes `Date ended`)
  - [ ] 2.9 Confirm idempotency by verifying list schemas, indexes, `ReadSecurity`/`WriteSecurity`, and 44 seeded rows via `m365 spo list get` / `list item list`

- [ ] 3.0 Build two scheduled Power Automate email flows (FR-16 & FR-17) *(standard connectors only; keep turned OFF until rollout)*
  - [ ] 3.1 Confirm the dedicated service account has a licensed mailbox (or `Send as` / shared mailbox permission) for `Office 365 Outlook - Send an email (V2)` so emails send cleanly from a Principia service address
  - [ ] 3.2 **Flow 1: 1st-of-month availability summary (FR-17):** Build a monthly recurrence flow (1st of each month, e.g. 09:00 UK) owned by the service account (share as co-owner with Tom & Clive):
    - List members of `sg-Principia-Registers-Staff` via `Microsoft Entra ID - Get group members` (standard connector; verify `Standard` badge in Flow)
    - Query `Skills Answers` filtered to `QuestionKey` in `SK-42`, `SK-43`, `SK-44` with **Pagination** enabled (threshold >= 5,000)
    - Email each member their currently recorded availability (or *"Not yet recorded"*) plus a link to open the Teams app and update if anything changed (no project/booking data in v1)
  - [ ] 3.3 **Flow 2: 3-month stale-entry reminder (FR-16):** Build a weekly recurrence flow (e.g. Mondays 09:00 UK) owned by the service account (share as co-owner with Tom & Clive):
    - Query `Skills Answers` (and `Conflicts of Interest` if Tom confirms both) with **Pagination** enabled (threshold >= 5,000) to find each staff member's latest `LastUpdated`
    - Identify users whose latest edit is >= 90 days ago (or missing), and **deduplicate** using a lightweight `Reminder Log` column/list or monthly/90-day cooldown so an overdue user is not emailed every week
    - Send email asking them to confirm their availability/record is still accurate, with a direct link to the app
  - [ ] 3.4 Test both flows against test accounts only (verify formatting, link, missing-data handling, and deduplication), confirm every connection is `Standard`, export flow definitions into `scripts/exports/`, and leave both flows **OFF** until Stage 2 / rollout

- [ ] 4.0 Build and publish the Power Apps canvas app (Teams + browser)
  - [ ] 4.1 Sign in as the dedicated service account (or build and transfer ownership) and create a new **tablet/responsive canvas app** (`Principia Skills & Conflicts`) in the default environment; connect **only** to the 3 SharePoint lists (standard connector)
  - [ ] 4.2 Add `App.OnStart` to cache `varUserEmail = Lower(User().Email)`, `varUserName = User().FullName`, `colQuestions` (`Filter('Skills Questions', Active = true)` sorted by `SortOrder`), and `varIsReviewer` (check against Reviewer list/group or lightweight `User().Email` lookup without breaking delegation)
  - [ ] 4.3 Build **Screen 1: Home**: clean branding, intro text, **visibility notice (FR-18)** (*"Please note, other than yourself the only other people who will have visibility to your responses are the Operations Director, Tom Needham-Bennett, and the CEO, Clive Garfield."*), last-updated dates for the signed-in user's Skills and Conflicts, two primary cards (**My Skills**, **My Conflicts of Interest**), and a **Reviewer View** button visible only when `varIsReviewer` is true (repeat the visibility notice banner at the top of both forms)
  - [ ] 4.4 Build **Screen 2: My Skills** (paged across the 9 sections):
    - Load `colMySkills` using strictly delegable `Filter('Skills Answers', UserKey = varUserEmail)`
    - Left/top section navigator showing the 9 sections with completion counts (e.g. `4 / 11`)
    - Flexible gallery rendering the active section's questions dynamically by `AnswerType` (`YNW_Details`, `YN_Details`, `Text`, `MultiSelect` ComboBox populated from `Split(ThisItem.Options, Char(10))`, `Number_1_5` with 1–5 validation)
    - Show the conditional `Details` text input only when `Answer = "Yes"` on `YNW_Details` / `YN_Details`
    - Save button patches each modified question (lookup by `AnswerKey = varUserEmail & "|" & QuestionKey`; update if exists, create if new, stamping `StaffName`, `Section`, `Question`, `LastUpdated`), plus clear save confirmation toast
    - **Zero** delegation warnings check (verify in Power Apps App Checker, gate A8)
  - [ ] 4.5 Build **Screen 3: My Conflicts of Interest**:
    - Load `colMyConflicts` using strictly delegable `Filter('Conflicts of Interest', UserKey = varUserEmail)`
    - Gate prompt when no `Current` entries exist: *"Do you work for any other organisations, either on a paid or pro bono basis?"* (`No` -> saves/updates single `Nothing to declare` row and stamps `LastUpdated`; `Yes` -> opens blank organisation form)
    - Hide `Nothing to declare` button whenever at least one `Current` row exists (FR-10); if user adds a first `Current` row while a `Nothing to declare` row exists, mark the old `Nothing to declare` row `Ended` (so it drops out of `Export - Active Conflicts`)
    - List of user's existing declarations (grouped/badged `Current` vs `Ended`), each clickable to edit, plus **`+ Add another organisation`** button (FR-08, no cap)
    - Organisation form with all 9 fields from the workbook (auto-filling `StaffName` and `PrincipiaEmail`), 4 conditional `Details` inputs shown only when the matching `Yes / No / Don't know` choice is `Yes`, and a **Mark as Ended** button (sets `Status = Ended`, prompts optional `DateEnded`, **no delete button** for staff)
  - [ ] 4.6 Build **Screen 4: Reviewer View** (FR-12):
    - Visible only to reviewers; dropdown/search of staff names (`Distinct` or delegable search)
    - Displays selected person's skills grouped by section and their conflicts (toggle: Active only vs All/Historic)
    - Direct links to the 3 locked SharePoint views (`Export - Skills`, `Export - Active Conflicts`, `Export - All Conflicts`) with a short reminder: *"Use Export to CSV (not Export to Excel)"*
  - [ ] 4.7 Save, publish, and share the app with `sg-Principia-Registers-Reviewers` and add **Tom Needham-Bennett** and **Clive Garfield** as app co-owners; do **not** share with `sg-Principia-Registers-Staff` until Stage 1 and 2 pass
  - [ ] 4.8 Publish the app to **Microsoft Teams** (Add to Teams / download Teams app package and pin/publish via Teams admin centre or app upload for test users) and verify it opens cleanly in both Teams and web browser
  - [ ] 4.9 Export the canvas app package (`.msapp` / `.zip` via Maker portal or `pac`) as a backup and store in `35-clients/principia-advisory/` or `scripts/exports/` (confirm no secrets inside)

- [ ] 5.0 Run pre-release security, licence, and export gates (before 11 January 2027)
  - [ ] 5.1 Check Power Apps app details: confirm **License designation = `Standard`** and every linked flow uses standard connectors only (gate A4)
  - [ ] 5.2 Check Power Apps App Checker: confirm **0** errors and **0** delegation warnings (gate A8)
  - [ ] 5.3 Write/run `scripts/Test-PrincipiaPermissions.ps1` (and manual UI check) for **Test Card 1 (A1)** using 2 non-admin staff test accounts (`Account A`, `Account B`) and 1 reviewer account:
    - Account A saves 1 skill (including a multi-select) and 2 conflicts, marks 1 conflict `Ended`, attempts to delete it in app and via direct SharePoint URL/REST -> confirm **0** deletes succeed
    - Account A re-saves the same skill -> confirm **0** duplicate rows created; test direct duplicate `AnswerKey` insert -> confirm SharePoint rejects it
    - Account B opens the app, browses to Account A's direct SharePoint item URL, runs a SharePoint REST query, and searches SharePoint -> confirm **0** of Account A's rows returned
    - Reviewer opens the app and SharePoint views -> confirm both accounts visible, `Export - Active Conflicts` hides the `Ended` row, `Export - All Conflicts` shows it with `Date ended`, and Reviewer permanent delete succeeds on 1 test row
  - [ ] 5.4 Run **Export to CSV** on all 3 views; open in Excel and verify column headings, UTF-8 characters, multi-select formatting, and that editing the file does **not** change SharePoint
  - [ ] 5.5 Verify service-account ownership and confirm Principia co-owner(s) can open the app in Power Apps Studio
  - [ ] 5.6 Log Test Card 1 pass/fail results in `assumptions/assumptions-principia-registers-v4.md`

- [ ] 6.0 Stage 1 testing, Stage 2 pilot, refinement, and rollout
  - [ ] 6.1 **Stage 1 (from 11 Jan 2027):** Share app + links with Catherine Greene and Tom Needham-Bennett with a short 5-bullet test guide (including **Export to CSV** reminder)
  - [ ] 6.2 Run **Test Card 2 (A2)** with Catherine and Tom: paste CSV exports into Principia's real Excel pivot workbook, refresh pivots, check the 4 multi-select questions, and test adding/retiring 1 question in `Skills Questions` without breaking headings
  - [ ] 6.3 Capture a snapshot of Stage 1 feedback in `user-interviews/snapshots/`; fix any Stage 1 issues (including switching multi-selects to 1-row-per-option if their pivot workbook requires it)
  - [ ] 6.4 **Stage 2 (week following 11 Jan 2027):** Add Tom's 1 to 5 chosen engagement leads to `sg-Principia-Registers-Staff` and share the app in Teams
  - [ ] 6.5 Run **Test Card 3 (A3)**: capture individual snapshots in `user-interviews/snapshots/` for each tester (completion time, friction points, 0 duplicates); if 3+ snapshots exist, run `/synthesize-snapshots`
  - [ ] 6.6 **Refinement:** Apply agreed question wording edits, reordering, or removals directly in `Skills Questions` (plus add seniority question if Tom supplied it); re-export app backup if any canvas change was made
  - [ ] 6.7 **Rollout:** Clear test rows, confirm final members of `sg-Principia-Registers-Reviewers` (Tom Needham-Bennett & Clive Garfield; remove Catherine Greene after Stage 1 unless Tom updates the visibility notice), add all ~50 staff to `sg-Principia-Registers-Staff`, share/pin the Teams app, turn **ON** both scheduled email flows (FR-16 & FR-17), and send a short staff launch note
  - [ ] 6.8 **Handover:** Add an operational handover note in `35-clients/principia-advisory/` (and IT Glue if applicable) covering site URL, service account, co-owners, how to add/retire a question in `Skills Questions`, and the **Export to CSV** procedure
  - [ ] 6.9 Finalise Autotask ticket hours against T&M billing, update `README.md` status to `Live`, and record final results in `assumptions-principia-registers-v4.md`
