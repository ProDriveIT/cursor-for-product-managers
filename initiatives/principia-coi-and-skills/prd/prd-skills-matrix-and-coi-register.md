# Skills Matrix and Conflicts of Interest Register

**Product Requirements Document for Principia Advisory**

| Item | Detail |
| --- | --- |
| Client | Principia Advisory |
| Prepared by | James Stock, Head of Operations, Pro Drive |
| Client stakeholders | Catherine Greene (Specialist Advisor); Tom Needham-Bennett (Director of Operations) |
| Version | 1.1 approved (updated 18 December 2026 after Tom Needham-Bennett's inline email reply) |
| Sources | Proposal of 23 October 2026; email exchange of 23 to 27 October 2026; requirements meeting of 16 December 2026; Tom Needham-Bennett sign-off email and [`Skills & conflicts questionnaires.xlsx`](../inputs/Skills%20&%20conflicts%20questionnaires.xlsx) of 18 December 2026; James Stock reply and Tom Needham-Bennett inline reply of 18 December 2026 |
| Status | Approved for build (1 minor clarification: confirm whether seniority question is dropped) |

## 1. Purpose

This document records what Pro Drive will build for Principia Advisory and how success will be judged. It brings together the October proposal, the follow-up email exchange, the requirements meeting on 16 December 2026 with Catherine Greene and Tom Needham-Bennett, and the approved questionnaire workbook received on 18 December 2026. Tom has taken over as Director of Operations from Vikki Barron and is the operational owner on the Principia side.

Where Tom's 18 December email and questionnaire workbook refined the 16 December draft, this document reflects those updates. Parsed question wording is in [`../inputs/questionnaires-2026-12-18.md`](../inputs/questionnaires-2026-12-18.md). Remaining open items are in section 12.

## 2. Background and problem

Principia needs one place, inside the Microsoft 365 environment it already uses, where around 50 staff can record their skills and declare outside interests or potential conflicts. A standard Microsoft Form is not suitable because every submission becomes a new response: a correction creates a second row, and someone at Principia would have to find and delete the old one each time. Staff need to open the entry they already have and update it.

The skills matrix and conflicts register are different things with different update frequencies. Someone who needs to record an additional organisation they work for should not have to go through the whole 44-question skills questionnaire.

## 3. Goals and non-goals

### Goals

- Give staff two simple forms in Microsoft Teams (and web browser), one for skills and one for conflicts of interest, that open their existing entries and save changes back to them.
- Store the records securely in SharePoint lists within Principia's own Microsoft 365 tenant, with access enforced by native list permissions.
- Produce data in a consistent, static shape that Principia can export to CSV/Excel for pivot-table dashboards without cleaning, and that can be queried with Copilot.
- Keep default conflicts outputs free of expired entries while preserving an audit trail of ended declarations.
- Deliver a working build for Principia testing by **Monday 11 January 2027**, using no new per-user Microsoft subscription for the core solution.

### Non-goals for this release

- Including upcoming work or booked project data in the monthly availability email (deferred to later in Q1; see section 9).
- Matching staff to upcoming projects, or drawing project data from other systems.
- A built dashboard or Power BI report. Principia will build its own Excel pivot dashboards from exports.
- The optional Copilot chat route for updating records.
- A live link between the records and Excel (such as SharePoint's connected `query.iqy` export).

## 4. Users and access

| User group | What they can do |
| --- | --- |
| Staff (about 50) | Open both forms in Teams or browser; see and update only their own skills and conflicts entries; cannot delete entries |
| Designated reviewers (initial: 2) | **Tom Needham-Bennett** (Operations Director) and **Clive Garfield** (CEO). `Full Control` on the lists: view everyone's records, filter active vs historic conflicts, export static CSV copies, and permanently delete entries entered in error or past retention. More people can be added later. |
| Skills-only reviewer (optional) | View `Skills Answers` and `Skills Questions` but not `Conflicts of Interest`, if Principia decides someone allocating work needs this |
| Test users (Catherine Greene and Tom Needham-Bennett) | Reviewer-level access to both forms and lists during Stage 1 testing so they can enter, edit, and clear test entries |
| Pro Drive and dedicated service account | Own and maintain the app, lists, and any optional flow, alongside named Principia co-owners |

Access is managed through two security groups: people who can fill out the forms (Staff), and people who can view all answers (Reviewers), plus an optional Skills-only group. Principia will confirm the final group members after Stage 1 testing. Keep the Reviewer group small because it can see outside interests.

## 5. Solution overview

The solution uses standard Microsoft 365 services:

1. A **Power Apps canvas app**, published in Microsoft Teams (and reachable by web browser), opens to a home screen with two choices: **My Skills** and **My Conflicts of Interest**, plus a **Reviewer view** visible only to reviewers.
2. **Power Apps patches directly to SharePoint as the signed-in user** using the standard SharePoint connector (no owner-connection flow is required for saving). Native SharePoint **item-level permissions** restrict staff to reading and editing only items they created, paired with a custom permission level (`Contribute` minus `Delete Items`, no Share). Reviewers hold `Full Control` and see all rows automatically.
3. **Three SharePoint lists** hold the configuration and records:
   - `Skills Questions` (catalogue list defining the 44 questions, 9 sections, order, answer types, options, and active flag).
   - `Skills Answers` (tall table: one row per person per answered question, keyed internally on an indexed `UserKey` column).
   - `Conflicts of Interest` (one row per person per declared organisation, plus a single `Nothing to declare` row when a person has no current outside organisation).
4. **Authorised reviewers** use locked SharePoint views and **Export to CSV** to download static copies (never `Export to Excel`, which creates a live `query.iqy` connection file).
5. **Two scheduled Power Automate flows (FR-16 and FR-17):** Standard-connector scheduled flows owned by the dedicated service account (requiring a licensed mailbox on the service account or a permitted shared `From` address):
   - **1st of the month availability summary (FR-17):** Emails each staff member their currently recorded availability (`SK-42`, `SK-43`, `SK-44`) with a link to update if anything has changed (no project/booking data in v1).
   - **3-month stale-entry reminder (FR-16):** Emails staff whose latest edit was 90+ days ago asking them to check their record is still accurate, with de-duplication so staff are not emailed repeatedly once overdue.

To prevent inherited apps from becoming uneditable when a staff member leaves, the dedicated service account owns the app, lists, and flows, with **Tom Needham-Bennett** and **Clive Garfield** added as co-owners.

## 6. Functional requirements

Priority uses Must (required for release), Should (expected in this release), and Could (included if time allows, otherwise a later phase).

| ID | Requirement | Priority | Notes (v1.0) |
| --- | --- | --- | --- |
| FR-01 | Provide two separate forms: a skills matrix form and a conflicts of interest form | Must | Confirmed |
| FR-02 | Make both forms available as an app in Microsoft Teams, and by web browser | Must | Confirmed |
| FR-03 | When a person opens a form, show their existing answers so they can edit rather than re-enter | Must | Confirmed |
| FR-04 | Saving an edit updates the existing entry and never creates a duplicate | Must | Matched on internal `UserKey` + `QuestionKey` (Skills) or SharePoint item ID (Conflicts) |
| FR-05 | Support free text, multi-select dropdown/combo box, number (1 to 5), date picker, and choice fields | Must | Exact formats from 18 Dec workbook (44 skills + 12 conflicts fields) |
| FR-06 | Support combined questions with a conditional details box when the answer is `Yes` | Must | Skills: `Yes / No / Would like to learn` (and `Yes / No` on `SK-12`). Conflicts: `Yes / No / Don't know` |
| FR-07 | Populate dropdowns such as sectors (18), regions (9), and months (12) from Principia's supplied lists | Must | Seeded into `Skills Questions` (`SK-23`, `SK-39`, `SK-43`, `SK-44`) |
| FR-08 | Each outside organisation is its own entry; a correction updates it, and staff can click `+ Add another organisation` with no fixed cap | Must | Confirmed with Tom 18 Dec |
| FR-09 | When a conflict expires, staff mark it as `Ended` (optional `Date ended`); staff cannot delete it. Reviewers (`Full Control`) can permanently delete errored entries or entries past retention | Must | Confirmed with Tom 18 Dec |
| FR-10 | Staff with no current outside organisation select `No` on the gate question to confirm `Nothing to declare` and refresh the review date; the option is hidden when a `Current` entry exists | Must | Confirmed |
| FR-11 | Staff can see and edit only their own records; reviewers can see everyone's records | Must | Enforced via native SharePoint item-level permissions + `Contribute` minus `Delete Items` |
| FR-12 | Reviewers can view one person's skills and interests together | Should | Reviewer screen in app (and/or grouped SharePoint views) |
| FR-13 | Reviewers can export static copies of both lists with fixed column headings every time | Must | Use **Export to CSV** from locked views; Conflicts defaults to `Active Conflicts` (`Status <> Ended`) plus an `All / Historic Conflicts` view |
| FR-14 | **Skills** exports identify staff by `Name` only (no email or company columns). **Conflicts** exports include both `Name` and `Principia email` (auto-filled from M365 sign-in) | Must | Updated 18 Dec per James Stock & Conflicts tab |
| FR-15 | Questions can be added, edited, reordered, or retired after testing without rebuilding the app or flow (for existing answer types) | Must | Driven by `Skills Questions` SharePoint list |
| FR-16 | Send an automated reminder email when a person has not edited their availability/entry for 3 months (90 days), asking them to check it is still accurate (with deduplication so no repeat spam) | Should | Confirmed by Tom 18 Dec (included in v1; clarify whether Conflicts is included alongside availability) |
| FR-17 | Send an automated email on the 1st of each month summarising each person's currently recorded availability (`SK-42`, `SK-43`, `SK-44`) and asking them to update if anything has changed | Should | Added 18 Dec per Tom (availability only; booked projects/upcoming work deferred to later in Q1) |
| FR-18 | Display a visibility notice on the app explaining who can view responses: *"Please note, other than yourself the only other people who will have visibility to your responses are the Operations Director, Tom Needham-Bennett, and the CEO, Clive Garfield."* | Must | Added 18 Dec per Tom; shown on Home and both forms (update text if more reviewers are added; check whether to mention IT support) |

## 7. Data model and reporting

Principia's 18 December `Skill questionnaire` tab is laid out wide (44 columns across). Storing and exporting Skills wide would create 73+ columns (once conditional details fields are added) and break FR-15 and pivot-table stability whenever a question changes. As confirmed in the 18 December email, Skills is stored and exported **tall** (one row per answer), while Conflicts is stored and exported **one row per organisation**.

### List 1: `Skills Questions` (catalogue)

Read-only to Staff; editable by Reviewers / service account.

| Column | Type | Notes |
| --- | --- | --- |
| `QuestionKey` (`Title`) | Single line of text (indexed, unique) | `SK-01` to `SK-44` |
| `Section` | Single line of text or Choice | One of the 9 sections |
| `SortOrder` | Number | Display order within the form |
| `QuestionText` | Multiple lines of text (plain) | Exact question wording (with 3 typos cleaned up) |
| `AnswerType` | Choice | `YNW_Details`, `YN_Details`, `Text`, `MultiSelect`, `Number_1_5` |
| `Options` | Multiple lines of text (plain) | Newline-separated options for `MultiSelect` (Sectors 18, Regions 9, Months 12) |
| `Active` | Yes/No | Toggle off to retire a question without losing historic answers |

### List 2: `Skills Answers` (tall)

Native item-level permissions: users read and edit only their own items. Staff role: `Contribute` minus `Delete Items`.

| Column | Type | Indexed? | Exported? | Notes |
| --- | --- | --- | --- | --- |
| `AnswerKey` (`Title`) | Single line of text (unique) | Yes | No | Lowercase `{UserKey}|{QuestionKey}` to block duplicates at the list layer |
| `UserKey` | Single line of text | **Yes** | No | Lowercase signed-in UPN/email for delegable `=` filtering (50 x 44 = 2,200 rows exceeds Power Apps' 2,000-row limit) |
| `StaffName` | Single line of text | No | **Yes** (as `Name`) | Auto-filled `User().FullName` |
| `QuestionKey` | Single line of text | Yes | No | Matches `Skills Questions.QuestionKey` |
| `Section` | Single line of text | No | **Yes** | Copied from `Skills Questions` for pivot slicing |
| `Question` | Multiple lines of text (plain) | No | **Yes** | Copied from `Skills Questions` (plain note so long prompts like `SK-13` do not truncate at 255 chars) |
| `Answer` | Multiple lines of text (plain) | No | **Yes** | Selected choice, number, text, or semicolon-joined multi-select |
| `Details` | Multiple lines of text (plain) | No | **Yes** | Filled only when `Answer = Yes` on `YNW_Details` / `YN_Details` |
| `LastUpdated` | Date and time | No | **Yes** (as `Last updated`) | Stamped on save |

*Note on multi-select pivoting:* Check `SK-23` (Sectors), `SK-39` (Regions), `SK-43`, and `SK-44` (Months) against Principia's pivot workbook in Stage 1. Default is semicolon-joined values in `Answer` (1 row per question); if Principia's pivots need individual slicer items, split those 4 questions into 1 row per selected option.

*Note on `Question` column length:* `SK-13` (Stakeholder management) is 275 characters. Use a plain multiple-lines-of-text column for `Question` so nothing truncates at SharePoint's 255-character single-line limit.

### List 3: `Conflicts of Interest` (one row per organisation)

Native item-level permissions: users read and edit only their own items. Staff role: `Contribute` minus `Delete Items`.

| Column | Type | Indexed? | Exported? | Notes |
| --- | --- | --- | --- | --- |
| `Title` | Single line of text | No | **Yes** (as `Organisation`) | Organisation name, or `Nothing to declare` |
| `UserKey` | Single line of text | **Yes** | No | Lowercase signed-in UPN/email for delegable `=` filtering |
| `StaffName` | Single line of text | No | **Yes** (as `Name`) | Auto-filled `User().FullName` |
| `PrincipiaEmail` | Single line of text | No | **Yes** (as `Principia email`) | Auto-filled `User().Email` (kept per 18 Dec decision) |
| `Status` | Choice | Yes | **Yes** | `Current`, `Ended`, `Nothing to declare` |
| `DateEnded` | Date | No | **Yes** (as `Date ended`) | Optional; set when marked `Ended` |
| `OrganisationType` | Multiple lines of text (plain) | No | **Yes** (as `Type of organisation`) | Sector, type of business, and location |
| `RoleAtOrg` | Single line of text | No | **Yes** (as `Role`) | Role at organisation |
| `DateBegan` | Date | No | **Yes** (as `Date work began`) | Date work began |
| `ExpectedDuration` | Single line of text | No | **Yes** (as `Expected duration`) | Expected duration |
| `PeopleInCommon` | Choice | No | **Yes** | `Yes`, `No`, `Don't know` |
| `PeopleInCommonDetails` | Multiple lines of text (plain) | No | **Yes** | Shown when `PeopleInCommon = Yes` |
| `SubjectOverlap` | Choice | No | **Yes** | `Yes`, `No`, `Don't know` |
| `SubjectOverlapDetails` | Multiple lines of text (plain) | No | **Yes** | Shown when `SubjectOverlap = Yes` |
| `ClientsInCommon` | Choice | No | **Yes** | `Yes`, `No`, `Don't know` |
| `ClientsInCommonDetails` | Multiple lines of text (plain) | No | **Yes** | Shown when `ClientsInCommon = Yes` |
| `OtherConflict` | Choice | No | **Yes** | `Yes`, `No`, `Don't know` |
| `OtherConflictDetails` | Multiple lines of text (plain) | No | **Yes** | Shown when `OtherConflict = Yes` |
| `LastUpdated` | Date and time | No | **Yes** (as `Last updated`) | Stamped on save |

### Locked reviewer export views (use Export to CSV)

| List | View name | Filter | Columns |
| --- | --- | --- | --- |
| `Skills Answers` | `Export - Skills` (default reviewer view) | None (or active questions only) | `Name`, `Section`, `Question`, `Answer`, `Details`, `Last updated` |
| `Conflicts of Interest` | `Export - Active Conflicts` (default) | `Status` is not equal to `Ended` | `Name`, `Principia email`, `Status`, `Organisation`, `Type of organisation`, `Role`, `Date work began`, `Expected duration`, `PeopleInCommon`, `PeopleInCommonDetails`, `SubjectOverlap`, `SubjectOverlapDetails`, `ClientsInCommon`, `ClientsInCommonDetails`, `OtherConflict`, `OtherConflictDetails`, `Last updated` |
| `Conflicts of Interest` | `Export - All Conflicts` (historic) | None | Same as above plus `Date ended` |

**Export rule:** Reviewers always use **Export to CSV**, never **Export to Excel**. CSV is a static, unconnected copy that opens in Excel and respects the active view filter. Editing the downloaded file does not change SharePoint.

## 8. Non-functional requirements

| Area | Requirement |
| --- | --- |
| Licensing | No new per-user subscription for the core solution. Validate the canvas app badge (`Standard`) and every linked flow before release. Check whether Principia already has 1 spare M365 licence (e.g. Business Basic or Premium) for the dedicated service account. |
| Security | Records stay in Principia's Microsoft 365 tenant. Access is enforced through native SharePoint item-level permissions and a custom `Contribute` minus `Delete Items` role, not only by hiding UI controls. |
| Ownership | All components owned by the dedicated service account, with named Principia co-owners, so the solution survives staff changes. |
| Usability | Page `My Skills` by the **9 sections** (1 to 11 questions per page) with a clear progress indicator so staff are not hit with 44 questions on one scrolling screen and ComboBoxes stay responsive. |
| Delegation and scale | 50 staff x 44 questions = 2,200 rows. Index `UserKey` (and `AnswerKey` unique) and use delegable `=` filters so every user loads only ~44 rows. Enable pagination on `Get items` in any reminder flow. |
| Retention | Follow Principia's internal records policy for staff records once confirmed. Until then, `Ended` rows remain hidden from the default export view and reviewers can delete entries past retention. |
| Maintainability | Adding, editing, reordering, or retiring a question uses `Skills Questions` rows with no app or flow rebuild (for existing `AnswerType` values). |

## 9. Delivery plan and timeline

| Stage | Activity | Who | Target | Status |
| --- | --- | --- | --- | --- |
| Inputs | Send final questions and spreadsheet mock-up | Principia (Tom and Catherine) | 16 or 17 December 2026 | **Done (18 Dec)** |
| Approval | Reply to ticket email confirming T&M terms and timeline | Principia (Tom) | Week of 16 December 2026 | **Done (18 Dec)** |
| Build | Provision SharePoint lists/permissions via CLI, build Power App, publish to Teams, run pre-release checks | Pro Drive (James Stock) | By **11 January 2027** | Ready to start |
| Testing stage 1 | Catherine and Tom test entry, edit, delete, CSV exports, and pivot workbook refresh | Principia | From 11 January 2027 | Planned |
| Testing stage 2 | Engagement leads test (1 to 5 people, including some who may find it harder) | Principia | Week following 11 January 2027 | Planned |
| Refinement | Remove or adjust questions in `Skills Questions` based on feedback | Pro Drive | After stage 2 | Planned |
| Rollout | Open to all ~50 staff, confirm final access groups, hand over co-ownership | Principia with Pro Drive | Shortly after stage 2 | Planned |

Tom returns on 4 January 2027. James is working until 24 December and from 26 December.

### Later phases (not in this release)

- Adding upcoming work and booked project data to the 1st-of-the-month availability email (later in Q1, once a project data source is agreed).
- AI-assisted matching of people to upcoming projects, and sharing upcoming project opportunities with the network.
- Optional Copilot chat for updating records, subject to a licence check.
- A dashboard or Power BI report, if required.

## 10. Commercial terms

- Time and materials at **£115 per hour, excluding VAT**.
- October estimate: two to three working days of setup and testing (expected under three days).
- Pro Drive checks in at agreed milestones or hour thresholds.
- Approved in writing by Tom Needham-Bennett on 18 December 2026 (replacing the signed fixed quote in the October proposal).

## 11. Acceptance criteria

- Account B sees **0** of Account A's rows in Teams, browser, direct SharePoint item URL, and SharePoint search.
- Editing an existing skill or conflict updates it; **0** duplicates are created (and a duplicate `AnswerKey` is blocked at the list layer).
- Staff can add multiple organisations via `+ Add another organisation` with no fixed cap.
- Staff can mark an expired conflict as `Ended`, and **0** staff delete attempts succeed (in app or via direct SharePoint URL).
- `Export - Active Conflicts` excludes `Ended` rows; `Export - All Conflicts` includes them with `Date ended`.
- `Nothing to declare` appears only when no `Current` entry exists; submitting it stamps `Last updated`.
- Catherine and Tom (reviewer access) can enter, edit, and permanently delete test entries during Stage 1.
- `Export to CSV` produces fixed headings on every download, does not create a live link, and refreshes Principia's pivot workbook without cleaning (including after adding/removing 1 test question).
- Canvas app badge reads `Standard` and every linked flow uses standard connectors only.
- At least 4 of 5 Stage 2 testers complete both forms and 1 edit with 0 duplicates and report acceptable completion time.

## 12. Dependencies, risks, and open questions

### Received inputs (18 December 2026)

- Written T&M approval and 11 January 2027 target confirmed by Tom Needham-Bennett.
- Final 44-question Skills tab (with 18 sectors, 9 regions, and month selectors) and 12-field Conflicts tab in [`../inputs/Skills & conflicts questionnaires.xlsx`](../inputs/Skills%20&%20conflicts%20questionnaires.xlsx).

### Still awaiting from Principia (none block starting the build)

- **Seniority question:** Tom replied with the visibility notice under this bullet (now FR-18) rather than a seniority question. Confirm whether to omit seniority for now or send wording/options.
- **3-month reminder scope (FR-16):** Confirm whether the 3-month reminder checks availability/skills only or also conflicts of interest.
- **Visibility notice wording (FR-18):** Confirm whether to add a short phrase noting IT support access for maintaining the system (plus note that Catherine has Stage 1 test access only).
- **Principia's Excel pivot workbook:** Needed for Stage 1 CSV refresh check.
- **Skills-only reviewer (optional):** Confirm whether anyone beyond Tom and Clive needs Skills-only access (after Stage 1).
- **Internal retention rule:** Confirm how long staff skills and ended conflict records should be kept.

### Risks

| Risk | Mitigation |
| --- | --- |
| 44-question skills form feels long and staff drop off | Page `My Skills` across the 9 sections; test with engagement leads in Stage 2 and retire/trim questions in `Skills Questions` |
| Multi-select cells (`Sectors`, `Regions`, `Months`) do not pivot how Principia expects | Test CSV export directly against their pivot workbook in Stage 1; split into 1 row per option if needed |
| Dedicated service account requires a paid M365 seat or hits Conditional Access | Check spare Principia licences and CA policies via `m365` before provisioning; confirm cost only if no spare seat exists |
| 2,200+ rows in `Skills Answers` hits Power Apps 2,000-row delegation cap | Index `UserKey` (single-line text) and filter strictly with `UserKey = Lower(User().Email)`; verify zero delegation warnings |
| Staff forget to click Export to CSV and accidentally use Export to Excel (`query.iqy`) | Document **Export to CSV** in Stage 1 handover and verify during walkthrough |

## 13. Build approach and changelog

### Code and CLI-first build approach (Pro Drive internal)

Build and verify via code/CLI against Principia's tenant wherever possible, rather than manual portal clicks:

- Switch via `Switch-M365Connection.ps1 principia` and verify `m365 status` shows `JStock_jit@principia-advisory.com` (see `35-clients/principia-advisory/connections.yaml`, where SharePoint write is already consented on `ProDrive-Ops-CLI`).
- Use `m365` / Graph / SharePoint REST scripts to audit licences, check service-account CA groups, create security groups, provision the 3 SharePoint lists (with columns, indexes, unique `AnswerKey`, native item-level permissions, custom `Contribute` minus `Delete Items` role, and locked export views), seed the 44 questions, and run automated privacy/non-delete checks.
- Use Power Platform CLI (`pac`) where supported to check environments, audit connectors/licences, and export the Power Apps canvas app (and any flow) as a versioned solution backup.
- Use Power Apps Studio UI only for canvas visual layout and formula wiring, then export the package so Refinement stays fast and auditable.

### Requirements changelog

| Version | Date | Summary of changes |
| --- | --- | --- |
| 0.1 | 16 Dec 2026 | Draft PRD following requirements meeting with Catherine Greene and Tom Needham-Bennett |
| 1.0 | 18 Dec 2026 | Approved for build after Tom's written sign-off and questionnaire workbook. Switched to 3-list design (`Skills Questions`, `Skills Answers`, `Conflicts of Interest`); updated FR-14 to keep `Principia email` on Conflicts (auto-filled); adopted native SharePoint item-level permissions (`Contribute` minus `Delete Items`) with direct Power Apps patching; added `+ Add another organisation` pattern (FR-08) and filtered `Active Conflicts` vs `All Conflicts` views (FR-09/FR-13); added `Would like to learn` wording, 9-section paging, 2,200-row delegation indexing, and 3 minor typo cleanups. |
| 1.1 | 18 Dec 2026 | Incorporated Tom's inline reply: named **Tom Needham-Bennett** and **Clive Garfield** as service account co-owners and initial reviewers; added visibility notice (FR-18); promoted 3-month stale-entry reminder (FR-16) and lightweight 1st-of-month availability-only email (FR-17, no project data yet) into v1 (standard connectors only, ~2 to 3 hrs added inside T&M); closed `SK-12` (`Yes / No + details`) with no objection. Left seniority question as a 1-line confirmation since Tom pasted the visibility notice in its place. |
