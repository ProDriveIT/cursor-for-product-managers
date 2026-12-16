# Skills Matrix and Conflicts of Interest Register

**Product Requirements Document for Principia Advisory**

| Item | Detail |
| --- | --- |
| Client | Principia Advisory |
| Prepared by | James Stock, Head of Operations, Pro Drive |
| Client stakeholders | Catherine Greene (Specialist Advisor); Tom Needham-Bennett (Director of Operations) |
| Version | 0.1 draft, following the requirements meeting on 16 December 2026 |
| Sources | Proposal of 23 October 2026; email exchange of 23 to 27 October 2026; requirements meeting of 16 December 2026 |
| Status | For Principia review |

## 1. Purpose

This document records what Pro Drive will build for Principia Advisory and how success will be judged. It brings together the October proposal, the follow-up questions answered by email, and the decisions made at the requirements meeting on 16 December 2026 with Catherine Greene and Tom Needham-Bennett. Tom has taken over as Director of Operations from Vikki Barron and is now the operational owner on the Principia side.

Where the meeting changed or refined the October proposal, this document reflects the meeting. Points still to be confirmed are listed in section 12.

## 2. Background and problem

Principia needs one place, inside the Microsoft 365 environment it already uses, where around 50 staff can record their skills and declare outside interests or potential conflicts. A standard Microsoft Form is not suitable because every submission becomes a new response: a correction creates a second row, and someone at Principia would have to find and delete the old one each time. Staff need to open the entry they already have and update it.

The skills matrix and conflicts register are different things with different update frequencies. Someone who simply needs to record an additional company they work for should not have to go through the whole skills questionnaire.

## 3. Goals and non-goals

### Goals

- Give staff two simple forms in Microsoft Teams, one for skills and one for conflicts of interest, that open their existing entries and save changes back to them.
- Store the records securely in SharePoint lists within Principia's own Microsoft 365 tenant, with access limited to the people who need it.
- Produce data in a consistent shape that Principia can export to Excel for pivot-table dashboards without cleaning, and that can be queried with Copilot.
- Deliver a working build for Principia testing by 11 January 2027, using no new Microsoft subscription for the core solution.

### Non-goals for this release

- The monthly availability and project summary email (see section 9, later phases).
- Matching staff to upcoming projects, or drawing project data from other systems.
- A built dashboard or Power BI report. Principia will build its own Excel pivot dashboards from exports.
- The optional Copilot chat route for updating records.
- A live link between the records and Excel.

## 4. Users and access

| User group | What they can do |
| --- | --- |
| Staff (about 50) | Open both forms in Teams, see and update only their own skills and conflicts entries |
| Designated reviewers (two or three people) | View everyone's records, one person at a time, and export to Excel |
| Skills-only reviewer (optional) | View skills but not outside interests, if Principia decides someone allocating work needs this |
| Test users (Catherine Greene and Tom Needham-Bennett) | Full access to both the forms and the lists during build and first-stage testing |
| Pro Drive and service account | Own and maintain the app, flow and lists |

Access will be managed as two groups: people who can fill out the forms, and people who can view the answers. Principia will confirm the names for each group after first-stage testing. The reviewer group can see outside interests, so it should stay small.

## 5. Solution overview

The solution uses Microsoft 365 services Principia already licenses:

1. A Power Apps app, published in Microsoft Teams, presents a home screen with two choices: My Skills and My Conflicts of Interest. It can also be reached in a web browser.
2. When a person saves a form, a Power Automate flow takes the input and either updates their existing entry or creates a new one.
3. Two SharePoint lists hold the records: one for skills and one for outside interests.
4. Authorised reviewers view the lists and download an Excel copy when they need a complete pack.

To avoid the ownership problem Tom described, where inherited forms and flows cannot be edited once the original owner leaves, the app, flow and lists will be owned by a dedicated service account, with named Principia staff added as co-owners.

## 6. Functional requirements

Priority uses Must (required for release), Should (expected in this release) and Could (included if time allows, otherwise a later phase).

| ID | Requirement | Priority |
| --- | --- | --- |
| FR-01 | Provide two separate forms: a skills matrix form and a conflicts of interest form | Must |
| FR-02 | Make both forms available as an app in Microsoft Teams, and by web browser | Must |
| FR-03 | When a person opens a form, show their existing answers so they can edit rather than re-enter | Must |
| FR-04 | Saving an edit updates the existing entry and never creates a duplicate | Must |
| FR-05 | Support dropdown, free text, yes/no, tick box and date or month picker fields | Must |
| FR-06 | Support combined questions, for example "Do you have experience working with X?" (No, Would like to, Yes), with a details box when the answer is Yes | Must |
| FR-07 | Populate dropdowns such as sector from lists Principia supplies; lists are not sourced automatically | Must |
| FR-08 | Each outside interest is its own entry; a correction updates it and a genuinely new interest creates a new entry | Must |
| FR-09 | When an interest ends, staff mark it as ended; the entry stays in the record and cannot be deleted by the employee | Must |
| FR-10 | Staff with no current interest can confirm "nothing to declare" and refresh the review date; the option is hidden when a current interest exists | Must |
| FR-11 | Staff can see only their own records; reviewers can see everyone's records | Must |
| FR-12 | Reviewers can view one person's skills and interests together | Should |
| FR-13 | Reviewers can export both lists to Excel with fixed column headings every time | Must |
| FR-14 | Records identify staff by name only; no email or company columns in the list or export | Must |
| FR-15 | Questions can be added or removed after testing without rebuilding the solution | Must |
| FR-16 | Send an automated reminder to anyone whose entry has not been updated within a set period | Could |

## 7. Data and reporting

The list layout will follow Principia's own spreadsheet mock-up, which Tom confirmed already exists. Each row is keyed on the person's name followed by the questions and answers. Unless the mock-up says otherwise, the Excel export will use the structure agreed by email in October:

| Export sheet | Columns | Shape |
| --- | --- | --- |
| Skills | Name, Question, Answer, Details, Last updated | One row per answer; a new question adds rows without changing the sheet's shape |
| Interests | Name, Company, Role, Status, Last updated, Notes | One row per company |

The export is a copy, not a live link. Editing the downloaded file does not change the records, and the records do not change the file until someone downloads a fresh copy. Because headings stay fixed, Principia can paste each sheet onto a data tab and refresh its pivot tables without cleaning the columns. Pro Drive will check the export against Principia's pivot workbook during testing.

Because the records live in SharePoint lists, Principia can also query them with Copilot (for example, "who has experience in this sector?") or connect them to other reporting later.

## 8. Non-functional requirements

| Area | Requirement |
| --- | --- |
| Licensing | No new Microsoft subscription or per-user fee for the core solution. Pro Drive will validate the Power Apps and Power Automate design against Principia's existing licences before build. |
| Security | Records stay in Principia's Microsoft 365 tenant. Access is enforced through list and app permissions, not only by hiding screens. |
| Ownership | All components owned by a service account, with Principia co-owners, so the solution survives staff changes. |
| Usability | Forms should be quick to complete. Principia may remove questions after testing if completion takes too long. |
| Retention | Follow Principia's internal records policy for staff records, once confirmed. |
| Maintainability | Adding or removing a question should be a small change to the form and flow. |

## 9. Delivery plan and timeline

| Stage | Activity | Who | Target |
| --- | --- | --- | --- |
| Inputs | Send final questions and the list mock-up | Principia (Tom and Catherine) | 16 or 17 December 2026 |
| Approval | Raise ticket; Principia replies to the automated email to confirm | Pro Drive, then Principia | Week of 16 December 2026 |
| Build | Build app, flow and lists; Pro Drive will start sooner and report early completion if time allows | Pro Drive (James Stock) | By 11 January 2027 |
| Testing stage 1 | Catherine and Tom enter, edit and delete entries and check how the list populates | Principia | From 11 January 2027 |
| Testing stage 2 | Engagement leads test (one to five people, including some who may find it harder) | Principia | Week following 11 January 2027 |
| Refinement | Remove or adjust questions based on feedback | Pro Drive | After stage 2 |
| Rollout | Open to all staff, then set final access groups | Principia with Pro Drive | Shortly after stage 2 |

Tom is not back until 4 January 2027 and confirmed there is no need to deliver before then. James is working until 24 December and from 26 December. Adding further test users after stage 1 takes minutes, so stage 2 can begin as soon as Principia signs off stage 1.

### Later phases (not in this release)

- A monthly email, for example on the first Monday of the month, summarising each person's recorded availability and projects, with links to update the skills matrix or conflicts register. Project data would need to come from a source outside these forms.
- AI-assisted matching of people to upcoming projects, and sharing upcoming project opportunities with the network.
- Optional Copilot chat for updating records, subject to a licence check.
- A dashboard or Power BI report, if required.

## 10. Commercial terms

The work will be charged on a time and materials basis at £115 per hour, excluding VAT. The October proposal estimated two to three working days of setup and testing; James expects the build to take less than three days. Pro Drive will check in at agreed milestones or hour thresholds so Principia can track progress, and time and materials leaves room for iteration after testing.

Pro Drive will raise a ticket, and Principia confirms approval by replying to the automated email. This replaces the signed sign-off and fixed quote described in the October proposal. Tom asked Pro Drive to send the rate details in writing.

## 11. Acceptance criteria

- One employee cannot open or view another employee's records.
- Editing an existing entry updates it; no duplicates are created.
- Ended interests remain on record and cannot be deleted by staff.
- "Nothing to declare" appears only when no current interest exists.
- Catherine and Tom can enter, edit and remove test entries and see the lists update correctly.
- Excel exports keep the same headings on every download and refresh Principia's pivot tables without cleaning.
- Stage 2 testers complete both forms successfully and report acceptable completion time.

## 12. Dependencies, risks and open questions

### Inputs needed from Principia

- Final questions for both forms in a spreadsheet: question, field type and dropdown options. The seniority question is likely to be included, following Tom's discussion with Nick.
- Standard lists for dropdowns such as sectors and months.
- The list layout mock-up (name plus question and answer columns).
- Names for the reviewer group, and whether anyone needs skills-only access.
- An administrator to grant the access Pro Drive needs at the start of the build.
- Any retention rule for staff skills and outside-interest records.

### Risks

| Risk | Mitigation |
| --- | --- |
| The questionnaire is long and staff take too long to complete it | Test with engagement leads and remove questions after stage 2 |
| Final question design adds complexity beyond the estimate | Time and materials with milestone check-ins |
| Licensing assumption does not hold for the final design | Validate against Principia's licences before build |
| Export does not fit Principia's pivot workbook | Test the export against the workbook during stage 1 |
| Holiday period delays inputs or testing | 11 January target already allows for this |

### Open questions

- Should test users be able to delete entries, given that the October proposal says staff mark interests as ended rather than delete them? Pro Drive recommends deletion only for reviewers.
- Is the stale-entry reminder (FR-16) wanted in this release, and after how many months?
- Who at Principia will be co-owner of the service account?

## 13. Actions from the meeting

| Action | Owner | Due |
| --- | --- | --- |
| Finalise and send questions for both forms | Tom Needham-Bennett and Catherine Greene | 16 or 17 December 2026 |
| Send the list mock-up spreadsheet | Principia | With the questions |
| Raise approval ticket and send hourly rate in writing | James Stock | 16 December 2026 |
| Reply to the automated approval email | Principia | On receipt |
| Build the solution and give Catherine and Tom test access | James Stock | By 11 January 2027 |
| Choose stage 2 testers from the engagement leads | Tom Needham-Bennett | By 11 January 2027 |

---

## Pro Drive internal engineering notes (reconcile before build)

Not part of the client-facing draft above. Carry these four technical findings from [`../delivery-plan.md`](../delivery-plan.md) and [`decision-principia-registers-v3.md`](./decision-principia-registers-v3.md) into build and Stage 1 review:

1. **Static export mechanism (FR-13 vs non-goal "no live link"):** SharePoint's built-in "Export to Excel" downloads a connected `query.iqy` file that refreshes from live records. Use **Export to CSV** from a locked view (opens cleanly in Excel as a static copy) or a standard-connector flow that writes a static copy. Do not expose `query.iqy` as the reviewer workflow.
2. **Tall vs wide schema check (§7 vs FR-15):** Inspect Principia's spreadsheet mock-up as soon as it arrives. If the mock-up is wide (one column per question) rather than tall (`Name, Question, Answer, Details, Last updated`), adding or removing questions (FR-15) changes the export headings and breaks fixed pivot-table pastes. Reconcile the schema with Tom and Catherine before building the Skills list and flow.
3. **Internal user key vs display-only export (FR-14):** Keep `Name` as the only person identifier in the reviewer view and export (no email or company column). Internally, match existing entries using the signed-in user's Entra identity (`Author` / UPN / Object ID in a hidden or non-exported system field) so display-name changes or duplicate names never break FR-04 or FR-11.
4. **SharePoint permission gap and Edit-without-Delete (FR-09, FR-11):** Keep both lists closed so staff cannot read other rows in the gap before item permissions lock down (create/update via flow or add-only list permission + custom item permission level: Edit without Delete, no Share). Give Catherine and Tom reviewer/owner rights during Stage 1 so they can delete test rows without giving delete rights to the staff role. Confirm every linked flow uses standard connectors only and the canvas app reads `Standard`.
5. **Code and CLI-first build approach:** Build and verify via code/CLI against the Principia tenant wherever possible, rather than manual portal clicks. Switch via `Switch-M365Connection.ps1 principia` and verify `m365 status` shows `JStock_jit@principia-advisory.com` (see `35-clients/principia-advisory/connections.yaml`, where SharePoint write is already consented on `ProDrive-Ops-CLI`). Script SharePoint lists, columns, locked export views, custom permission levels, security groups, licence audits, and automated privacy/non-delete checks via `m365` / Graph / SharePoint REST, and use Power Platform CLI (`pac`) where supported to inspect/export Power Apps and Power Automate definitions. Fall back to Studio UI only where visual wiring requires it, then export backups so Refinement changes (FR-15) stay fast and repeatable.
