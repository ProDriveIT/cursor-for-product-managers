# Bruce Loop notes: New monthly client report

**Source:** [Client-Report-Bruce-Loop-2026-12-22.pdf](./Client-Report-Bruce-Loop-2026-12-22.pdf)  
**Loop title:** New monthly client report  
**Export stamp on PDF:** 22/12/2026, 11:27  
**Sample HTML named in Loop:** last modified by Bruce Penson 21/12/2026 7:12:44 AM  
**Status:** Design notes from Bruce. Not a signed product decision.

This is a transcription of the image PDF so the initiative can be read without opening the export. Wording follows the Loop. Comments from James and Matt are kept and attributed.

## Purpose

The goal is to show the added value of the work Pro Drive is doing for clients, so they see what they are getting for the money and get more engaged in the process.

## Existing reports Bruce named as sources

- Monthly client activity report
- Huntress report
- Mimecast Human risk reports
- Lifecycle Insights reporting
- Various Inforcer reports

## First field list (pages 1–2)

| # | Report item | Source named | Notes on the Loop |
|---|-------------|--------------|-------------------|
| 1 | Executive summary | AI, from other content | |
| 2 | Tickets closed, split into end-user tickets and proactive work | Autotask tickets | James: reuse automated KPI process; runs weekly; would not take long to tack this on |
| 3 | % tickets responded to within SLA | Autotask tickets | |
| 4 | TAM improvements discovered / implemented | Autotask tickets / LCI reporting | Limited monthly change |
| 5 | Security incidents detected | Autotask tickets / Huntress | Overview funnel from Huntress report |
| 6 | Human risk, section 4.2 | Mimecast Human Risk report | Already scheduled for clients. James: turn it off and combine only if the client wants the detailed report |
| 7 | Shadow AI report | Inforcer | |
| 8 | Pro Drive all-client improvement projects update | Word document, or maybe a Loop component | |
| 9 | Quotes not approved / declined | Autotask | |
| 10 | Last / next TAM review date | Autotask | |
| 11 | Next TAM review date | LCI | Different TAM review types: full, infrastructure, security |
| 12 | Last vCIO meeting date | Autotask | |
| 13 | Next vCIO meeting date | TAM / vCIO spreadsheet | |
| 14 | NPS score | PowerBI / Google | Matt: cross Pro Drive one or the client one. Bruce: average NPS over the prior X months. Matt 14/07/2026: OK |
| 15 | Cyber security training report | Mimecast | Matt: this is in the Mimecast Human risk report. Matt 14/07/2026: OK |
| 16 | Noisiest device / application / user | Autotask | James: can be done accurately by user if they log it themselves; device and application need analysis for consistent results |

## Layout Bruce listed (pages 2–3)

1. Text executive summary at the top
2. What happened last month, including:
   - Preventative tickets actioned (proactive tickets)
   - End-user request processed (service requests)
   - End-user incidents resolved (incidents)
   - Jobs and projects completed
   - Performance to SLA = X %
   - Improvements made
   - Alignment work last month
   - Cross-client improvement projects implemented
   - Cyber security: security incidents detected; risky staff (from Engage report); Shadow AI apps reported
3. What’s coming up:
   - Next TAM review
   - Next vCIO meeting
   - Pro Drive improvement project planned (example: passkeys, improve Compliant package)

## Proof-of-concept field list (pages 3–5)

This is the list that matches the HTML sample.

| # | Report item | Source named | Notes on the Loop |
|---|-------------|--------------|-------------------|
| 1 | Executive summary | AI from other content | |
| 2 | Proactive tickets actioned | Autotask | Bruce: tickets closed, or tickets worked on? Could use tickets with more than 1 hr time logged, because tickets can stay open |
| 3 | Service requests processed | Autotask | |
| 4 | Incident tickets resolved | Autotask | |
| 5 | % tickets responded to within SLA | Autotask | |
| 6 | SharePoint storage | M365 or maybe Inforcer | |
| 7 | Jobs & projects completed | Autotask | |
| 8 | Alignment jobs carried out | Autotask | Same open/closed question as proactive tickets |
| 9 | Improvements made last month | Autotask | AI pull from proactive Autotask ticket descriptions. Are all these on client tickets, or do all-client tickets cover this? |
| 10 | Cyber security incidents detected & blocked | Autotask and/or Huntress | |
| 11 | Staff flagged as higher cyber risk | Mimecast Human Risk | Same combine-or-leave question as item 6 on the first list. James comment repeated |
| 12 | Shadow AI report | Inforcer / M365 | |
| 13 | Pro Drive all-client improvement projects update | Autotask, or keep a log somewhere | Use AI to create a roll-up. There are longer-term projects rather than specific alignment tasks |
| 14 | Next alignment audit | Danny to advise | |
| 15 | Next strategic planning meeting | TAM / vCIO spreadsheet | Bruce: move to a more durable location, e.g. SharePoint? |

## Placeholder map on the HTML sample (pages 4–5)

| Placeholder | Source named on Loop |
|-------------|----------------------|
| `{{exec_summary_text}}` | ScalePad and Huntress MCPs and WorkIQ |
| `{{proactive_tickets}}` | ScalePad |
| `{{service_requests}}` | ScalePad |
| `{{incidents_resolved}}` | ScalePad |
| `{{sla_percent}}` | ScalePad |
| `{{sharepoint_percent}}` | Inforcer |
| `{{jobs_projects_completed}}` | ScalePad |
| `{{alignment_jobs}}` | ScalePad |
| `{{improvement_item_1}}` … `{{improvement_item_3}}` | ScalePad and WorkIQ |
| `{{cyber_incidents}}` | Huntress |
| `{{risky_staff_count}}` | Mimecast report export |
| `{{shadow_ai_apps}}` | Inforcer |
| `{{cross_client_delivered}}` | SharePoint list (to be created) |
| `{{cross_client_planned}}` | SharePoint list (to be created) |
| `{{next_alignment_audit_date}}` | ScalePad |
| `{{next_strategic_meeting_date}}` | ScalePad |
| `{{account_manager_name}}` | ScalePad |
| `{{account_manager_email}}` | ScalePad |

## HTML sample sections (from the supplied file)

Header, executive summary, Keeping you running (three tiles + SLA bar + SharePoint storage), Moving you forward (two tiles + improvements), Keeping you safe (three tiles), Improvements across our client base (delivered / planned), Looking ahead (next alignment audit, next strategic planning meeting), footer with account manager.

Sample identity: Hartley & Shaw Solicitors LLP, July 2026, account manager Chris Ross-Lewin. Treat every figure as sample data.
