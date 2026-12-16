# Interview Snapshot: Principia requirements meeting (Catherine Greene and Tom Needham-Bennett)

**Date:** 2026-12-16  
**Type:** Stakeholder requirements meeting (not an end-user usability test or contextual observation)  
**Duration:** Not recorded in source  
**Interviewer(s):** James Stock (Head of Operations, Pro Drive)  
**Evidence grade:** Verified stakeholder decisions (replaces unnamed-sponsor October brief; end-user behaviour still untested until Stage 2)  
**Depth:** Quick

## Quick facts

- **Who:** Catherine Greene (Specialist Advisor) and Tom Needham-Bennett (Director of Operations, replacing Vikki Barron as operational owner at Principia Advisory).
- **Segment:** Regulated advisory firm (~50 staff), managed IT client of Pro Drive (`principia-advisory`).
- **Tools named:** Microsoft Teams, web browser, Power Apps, Power Automate, SharePoint lists, Excel (pivot-table dashboards from static exports), Copilot (later-phase querying/updates).
- **Setting:** Requirements alignment meeting following the 23 October proposal and 23 to 27 October email exchange.
- **What is still absent:** Final question spreadsheet and Principia's existing list mock-up (due 16 or 17 December), direct observation of an employee completing a form, named reviewer group, and internal retention rule.

## Memorable points (paraphrased from meeting record; no verbatim transcript)

- Tom highlighted an operational failure mode from past tools: inherited forms and flows become uneditable once the original creator leaves. Dedicated service-account ownership with Principia co-owners is required from day one.
- Principia already has a spreadsheet mock-up showing their expected list shape (name followed by questions and answers) and plans to build its own Excel pivot dashboards from downloaded copies.
- Tom is away until 4 January 2027 and confirmed delivery for testing by 11 January 2027 fits their calendar.

## Story summary

### Story 1: Inherited forms breaking after staff turnover

- **Context:** Discussing long-term ownership and maintenance of the new Power Apps app, flows, and SharePoint lists.
- **What happened:** Tom described prior experience where forms and flows owned by a single staff member could not be edited after that person left the organisation.
- **Outcome:** Agreed that all components (app, flows, SharePoint lists) will be owned by a dedicated service account, with named Principia staff added as co-owners.
- **Key moments:** Operational continuity is a non-negotiable requirement for the new Director of Operations, not an afterthought.

### Story 2: Avoiding questionnaire fatigue during rollout

- **Context:** Planning how to test the completed forms before opening them to all ~50 staff.
- **What happened:** Stakeholders agreed on two-stage testing: Catherine and Tom test data entry, edits, and list output first (from 11 January), then 1 to 5 engagement leads test the forms, deliberately including colleagues who may find new tools harder. Principia plans to cut or adjust questions after Stage 2 if completion takes too long.
- **Outcome:** FR-15 (add/remove questions without rebuilding) and T&M billing (£115/hr) were chosen specifically to support iteration after Stage 2 feedback.
- **Key moments:** Questionnaire length is explicitly recognised as the main adoption risk.

## Opportunities

- **Prevent orphaned M365 automations:** Service-account ownership + named co-owners solves Tom's leaver pain point.
- **Keep forms short and easy to prune:** Making question changes low-effort (FR-15) lets Principia trim friction immediately after Stage 2 testing.
- **Keep reviewer exports pivot-ready:** Matching fixed headings to Principia's pivot workbook avoids recurring manual spreadsheet cleanup.
- **Keep staff records free of unnecessary identifiers:** Exporting by name only (no email or company columns, FR-14) matches Principia's preferred reporting shape.
- **Stage future value without bloating v1:** Deferring monthly availability/project emails, AI project matching, Copilot chat updates, and Power BI dashboards keeps v1 focused and deliverable by 11 January 2027.

## Insights

- **Decision bottleneck cleared:** Replacing the unnamed October sponsor with Tom Needham-Bennett and switching from formal signed fixed quote to ticket + email-reply T&M approval (£115/hr) removes the commercial stall.
- **Real user validation still lies ahead:** All evidence to date is stakeholder intent. Stage 2 testing with engagement leads (including less technical users) is the first real behavioural test; capture per-person snapshots from those sessions before Refinement.
- **Schema alignment is the immediate technical dependency:** Inspect Principia's spreadsheet mock-up as soon as it arrives to verify whether it conflicts with the tall `Name, Question, Answer, Details, Last updated` shape agreed in October.
