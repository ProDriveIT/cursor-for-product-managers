# Tasks: Principia skills matrix and conflicts of interest register

**Source PRD:** [`../prd/prd-skills-matrix-and-coi-register.md`](../prd/prd-skills-matrix-and-coi-register.md) (v1.1 approved, 18 December 2026)  
**Parsed inputs:** [`../inputs/questionnaires-2026-12-18.md`](../inputs/questionnaires-2026-12-18.md) · [`Skills & conflicts questionnaires.xlsx`](../inputs/Skills%20&%20conflicts%20questionnaires.xlsx)  
**Assumptions and gates:** [`../assumptions/assumptions-principia-registers-v4.md`](../assumptions/assumptions-principia-registers-v4.md)  
**Technical reference:** [`../delivery-plan.md`](../delivery-plan.md) · [`../prd/decision-principia-registers-v3.md`](../prd/decision-principia-registers-v3.md)  
**Status:** Canvas published unshared 22 Dec 2026. FR-16 and FR-17 created and Off. Next: Test Card 1.
**Build target:** Principia Advisory Microsoft 365 tenant (`35-clients/principia-advisory/AGENTS.md` in Supporting Data), ready for Stage 1 testing by **Monday 11 January 2027**.

## Relevant files and tenant components

### Principia M365 tenant components (to provision and verify)

- **Service account and co-owners** (Entra ID / M365): Dedicated owner for the SharePoint site/lists, Power Apps canvas app, and any optional flow, with named Principia co-owners.
- **Entra security groups**: Staff group (~50 users), Reviewers group (2 to 3 named people), and optional Skills-only reviewer group.
- **SharePoint site and custom permission level**: Dedicated private team/communication site (or existing HR/Ops site) with custom role `Contribute - No Delete` (`Contribute` minus `DeleteListItems` and `DeleteVersions` if appropriate, no Share).
- **SharePoint list: `Skills Questions`**: Catalogue of the 44 questions across 9 sections (`QuestionKey`, `Section`, `SortOrder`, `QuestionText`, `AnswerType`, `Options`, `Active`).
- **SharePoint list: `Skills Answers`**: Tall list (`AnswerKey` indexed, `UserKey` indexed, `StaffName`, `QuestionKey` indexed, `Section`, `Question` multi-line plain, `Answer`, `Details`, `LastUpdated`). Native item-level permissions (`ReadSecurity=2`, `WriteSecurity=2`). SharePoint refuses `EnforceUniqueValues` on a list with those item-level settings, so the canvas app must Patch by `AnswerKey` to keep one row per person per question.  
- **SharePoint list: `Conflicts of Interest`**: One row per organisation (`Title`/`Organisation`, `UserKey` indexed, `StaffName`, `PrincipiaEmail`, `Status`, `DateEnded`, `OrganisationType`, `RoleAtOrg`, `DateBegan`, `ExpectedDuration`, 4x `Yes/No/Don't know` + 4x `Details`, `LastUpdated`). Native item-level permissions (`ReadSecurity=2`, `WriteSecurity=2`).
- **Power Apps canvas app (Teams + browser)**: 4 screens (`Home`, `My Skills` paged across 9 sections, `My Conflicts of Interest` list + add/edit form + `+ Add another organisation`, `Reviewer` single-person combined view). Patches directly as signed-in user (standard SharePoint connector).
- **Scheduled Power Automate flows (FR-16 & FR-17)**: Two standard-connector flows owned by the dedicated service account (SharePoint + Office 365 Outlook + Recurrence + Office 365 Groups/Entra): (1) 1st-of-month availability summary (`SK-42`, `SK-43`, `SK-44`, no project data in v1), and (2) 3-month (90-day) stale-entry reminder with deduplication. Keep both **turned off** until Stage 2 / rollout so nobody gets emailed early.

### Project tracking and script files

- `initiatives/principia-coi-and-skills/scripts/`: `Provision-PrincipiaRegisters.ps1`, `skills-questions-seed.json`, and `Test-PrincipiaRegisters.ps1`.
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
  - [x] 0.1 Confirm `c:\work\cursor-for-product-managers` is on `main` (or create a working branch if preferred for build scripts) and create `initiatives/principia-coi-and-skills/scripts/` (done 22 Dec 2026)
  - [x] 0.2 Run `Switch-M365Connection.ps1 principia` and verify `m365 status` returns `JStock_jit@principia-advisory.com` (done 22 Dec 2026)
  - [x] 0.3 Verify SharePoint admin/write token scope works on `https://principiaadv-admin.sharepoint.com/` (e.g. `m365 spo site list --output table`) (done 22 Dec 2026)
  - [x] 0.4 Check whether Power Platform CLI (`pac`) is installed locally (`pac help`); if missing, install via `winget install Microsoft.PowerAppsCLI` or note fallback to Power Apps Maker portal `.msapp` / `.zip` export. `pac` 2.11.2 is installed. Auth remains `James.Stock@prodriveit.co.uk` until James asks to switch.
  - [ ] 0.5 Record the Autotask ticket number in `README.md` once raised/linked

- [x] 1.0 Complete commercial approval and receive Principia inputs *(3 minor replies tracked below; do not block Task 2.0)*
  - [x] 1.1 Receive Tom Needham-Bennett's written T&M sign-off (£115/hr ex VAT) and 11 January 2027 target confirmation (done 18 Dec 2026)
  - [x] 1.2 Archive `Skills & conflicts questionnaires.xlsx` in `inputs/` and parse into `inputs/questionnaires-2026-12-18.md` (done 18 Dec 2026)
  - [x] 1.3 Promote PRD to v1.0 and assumptions to v4 reflecting 3-list design, tall Skills export, `Principia email` kept on Conflicts, and native item-level permissions (done 18 Dec 2026)
  - [x] 1.4 Send reply to Tom answering his 2 conflicts questions and asking the 3 open points (done 18 Dec 2026)
  - [x] 1.5 Record Tom's 18 Dec inline replies: co-owners/reviewers = Tom Needham-Bennett & Clive Garfield; visibility notice (FR-18); 1st-of-month availability email (FR-17) + 3-month stale-entry reminder (FR-16); tall layout & `SK-12` accepted; PRD promoted to v1.1 (done 18 Dec 2026)
  - [ ] 1.6 *(Quick follow-up; does not block build)* Confirm with Tom: (a) whether a seniority question is still wanted or dropped (he pasted the visibility notice under that bullet), (b) whether the 3-month reminder covers availability/skills only or also conflicts, and (c) whether to add a short IT-support phrase to the visibility notice

- [x] 2.0 Verify tenant licences, set up service account, and script SharePoint lists/permissions via CLI
  - [x] 2.1 Query Principia's subscribed SKUs via `m365` / Graph (`subscribedSkus`) to confirm Business Premium/Basic coverage for staff and check whether 1 spare M365 seat exists for the dedicated service account (gate A4). No spare paid seat; Business Basic purchased 22 Dec 2026.
  - [x] 2.2 Check existing Principia service accounts and Conditional Access exclusion/MFA rules so the service account can own the app without CA lockouts (gate A6). `svc-registers` stays in Support/Admin only; no CA hole created. Done 22 Dec 2026.
  - [x] 2.3 Check Power Platform environments to confirm the default environment is **not** a Managed Environment (gate A4). After Principia consent on 22 Dec 2026, `m365 pp environment get --default --asAdmin` returned `Principia Advisory SARL (default) (Upgrade)` with `governanceConfiguration.protectionLevel` = `Basic`. The separate `Lisa Young` developer environment is `Standard` and is not the build target.
  - [x] 2.4 Create (or confirm) the dedicated service account (e.g. `svc-registers@principia-advisory.com`), assign licence, store credentials in Pro Drive's password vault / IT Glue per SOP, and check if an existing spare seat avoids extra cost. Account created and Business Basic assigned 22 Dec 2026. James stored the reset password in Bitwarden the same day.
  - [x] 2.5 Create Entra security groups: Staff `d4832d30-8c2f-4608-9333-ae815daedcba` and Reviewers `aa611c36-8e5d-4f07-9106-65569acb660b`. Stage 1: Tom + Catherine on Staff; Tom + Clive + Catherine on Reviewers. Remove Catherine from Reviewers before rollout unless Tom adds her to the notice. Done 22 Dec 2026.
  - [x] 2.6 Create dedicated private SharePoint site `https://principiaadv.sharepoint.com/sites/SkillsAndConflicts` (communication site, English 1033, sharing off, no M365 group). Owner `svc-registers`; site collection admins `svc-registers`, `JStock_jit`, Tom, Clive. Done 22 Dec 2026.
  - [x] 2.7 Generate `scripts/skills-questions-seed.json` from the 44-question workbook: 9 sections, typo fixes (`practical/`, `should`), 9 regions, 18 sectors, 12 months, and `SK-12` as `YN_Details`. Done 22 Dec 2026.
  - [x] 2.8 Write and run `scripts/Provision-PrincipiaRegisters.ps1`. Custom role `Contribute - No Delete` id `1073741924`. Lists, indexes, item-level security, export views, and 44 seed rows are live. `AnswerKey` is indexed; SharePoint blocks unique values on lists with `ReadSecurity=2` / `WriteSecurity=2`. Done 22 Dec 2026.
  - [x] 2.9 Confirm idempotency: second provision run skipped unchanged seed rows; `Test-PrincipiaRegisters.ps1` passed with 44 questions, Skills Answers and Conflicts at 2/2, and SK-13 length 275. Done 22 Dec 2026.

- [ ] 3.0 Build two scheduled Power Automate email flows (FR-16 & FR-17) *(standard connectors only; keep turned OFF until rollout)*
  - [x] 3.1 Confirm the dedicated service account has a licensed mailbox (or `Send as` / shared mailbox permission) for `Office 365 Outlook - Send an email (V2)` so emails send cleanly from a Principia service address. Graph shows `svc-registers@` enabled with mail `svc-registers@principia-advisory.com` and Business Basic assigned (22 Dec 2026).
  - [x] 3.2 **Flow 1: 1st-of-month availability summary (FR-17):** Built as `svc-registers@` (`bb2124af-eb57-468d-8e4a-c25235db0593`) and left **Off**. Recipients come from `Staff Directory`, not the Entra ID connector. Co-owner share with Tom and Clive is still open.
    - Query `Skills Answers` filtered to `QuestionKey` in `SK-42`, `SK-43`, `SK-44`
    - Email each member their currently recorded availability (or *"Not yet recorded"*) plus a link to open the app
  - [x] 3.3 **Flow 2: 3-month stale-entry reminder (FR-16):** Built as `svc-registers@` (`f1ea8e51-35d4-4405-8ad2-d626f151cf9a`) and left **Off**. Watches `Skills Answers` only until Tom confirms Conflicts. Dedupes through `Reminder Log`. Co-owner share with Tom and Clive is still open.
  - [ ] 3.4 Test both flows against test accounts only (verify formatting, link, missing-data handling, and deduplication), confirm every connection is `Standard`, export flow definitions into `scripts/exports/`, and leave both flows **OFF** until Stage 2 / rollout. Definitions and zips are in `scripts/flows/` and `scripts/exports/`. Live send test is still open.

- [ ] 4.0 Build and publish the Power Apps canvas app (Teams + browser)
  - [x] 4.1 Signed in as `svc-registers@` and created canvas app `Principia Skills & Conflicts` (`600d8284-3c76-4ef1-8a99-5da7768c3b48`) in the default environment. Connected to the SharePoint lists on `SkillsAndConflicts`.
  - [x] 4.2 `App.OnStart` caches user, questions, drafts, reviewers, and the signed-in user's skills and conflicts.
  - [x] 4.3 **Screen 1: Home** built with Principia branding, FR-18 notice, last-saved dates, My Skills / My Conflicts cards, and reviewer button when `varIsReviewer` is true.
  - [x] 4.4 **Screen 2: My Skills** built across the 9 sections. Unanswered questions stay blank. Section answered-counts were dropped. Save sits after Previous/Next. Owner save, leave, and reopen restored previous answers (22 Dec 2026). App Checker / delegation (gate A8) still open.
  - [x] 4.5 **Screen 3: My Conflicts of Interest** built, including the gate, Current/Ended list, add/update, and Mark as Ended. Owner add, reopen, and edit restored the organisation record (22 Dec 2026).
  - [x] 4.6 **Screen 4: Reviewer View** built, with export links and Active/All toggle.
  - [ ] 4.7 Save, publish, and share the app with `sg-Principia-Registers-Reviewers` and add **Tom Needham-Bennett** and **Clive Garfield** as app co-owners; do **not** share with `sg-Principia-Registers-Staff` until Stage 1 and 2 pass. Published 22 Dec 2026. `sharedUsersCount` is 0.
  - [ ] 4.8 Publish the app to **Microsoft Teams** (Add to Teams / download Teams app package and pin/publish via Teams admin centre or app upload for test users) and verify it opens cleanly in both Teams and web browser. Web play URL works for the owner.
  - [x] 4.9 Export backup stored in `scripts/exports/Principia-Skills-Conflicts-published.msapp`. Source YAML is generated by `scripts/canvas/Write-CanvasYaml.py`.

- [ ] 5.0 Run pre-release security, licence, and export gates (before 11 January 2027)
  - [ ] 5.1 Check Power Apps app details: confirm **License designation = `Standard`** and every linked flow uses standard connectors only (gate A4)
  - [ ] 5.2 Check Power Apps App Checker: confirm **0** errors and **0** delegation warnings (gate A8)
  - [ ] 5.3 Write/run `scripts/Test-PrincipiaPermissions.ps1` (and manual UI check) for **Test Card 1 (A1)** using 2 non-admin staff test accounts (`Account A`, `Account B`) and 1 reviewer account:
    - Account A saves 1 skill (including a multi-select) and 2 conflicts, marks 1 conflict `Ended`, attempts to delete it in app and via direct SharePoint URL/REST -> confirm **0** deletes succeed
    - Account A re-saves the same skill -> confirm **0** duplicate rows created. SharePoint cannot reject a duplicate `AnswerKey` while item-level security is on, so the app Patch-by-`AnswerKey` path is the control.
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
