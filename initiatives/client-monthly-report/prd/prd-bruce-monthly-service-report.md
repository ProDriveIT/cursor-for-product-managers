# PRD: Monthly client service report (Bruce layout)

**Initiative:** client-monthly-report  
**Version:** 1.0 draft (22 Dec 2026)  
**Status:** Signed 22 Dec 2026. James accepted decision A and answered questions 2–6. See [decision](../decision-bruce-layout-scalepad-2026-12-22.md).  
**Owner:** James Stock (ops). Approver: that client’s vCIO.  
**Design control:** [inputs/monthly_service_report_sample.html](../inputs/monthly_service_report_sample.html)  
**Prior working PRD:** [prd-monthly-client-service-report.md](./prd-monthly-client-service-report.md) (Quest layout, 28 Sep). Keep it as history. This page is the current spec if James signs the 22 Dec decision.  
**Audience:** James, Bruce, and whoever builds the monthly job. A junior engineer should be able to implement from this page plus the HTML sample.

## 1. Introduction

Clients cannot see most of the managed service. Preventative work, alignment, and estate fixes do not show up as tickets they feel. Bruce designed a monthly HTML report that shows that work in plain language. The proof-of-concept uses sample data for Hartley & Shaw Solicitors LLP.

This product produces that report for a real client, for one closed calendar month, without a person sitting in Cursor, and without tying the run to Bruce’s or James’s login. That client’s vCIO reviews the draft and approves it. A human sends. Nothing reaches the client before that approval.

## 2. Goals

| Goal | Target |
|------|--------|
| Layout match | One HTML draft uses the sample sections, order, and Branding 2026 chrome |
| Facts without a model | One complete `facts.json` per in-scope client per closed month |
| Number lock | Every figure on the draft equals the same field in `facts.json` |
| Unattended run | Month job completes with no interactive login |
| Identity | Production credentials belong to a service identity, not a named person’s daily account |
| vCIO gate | 100% of client sends have an approval record from that client’s vCIO |
| Time to draft | Review file exists within 1 working day after facts land |
| Isolation | A draft contains one client’s data only |

Coverage of every managed client is a later phase. The first live cycle is one named client.

## 3. User stories

**US-1 Unattended facts**  
As ops, I want a scheduled job to write `facts.json` after month close so nobody has to open ScalePad, Autotask, or Cursor to start the report.

**US-2 Bruce layout**  
As a client reader, I want the monthly HTML Bruce designed, with figures for my organisation only.

**US-3 vCIO review**  
As that client’s vCIO, I want a draft in Ready for review so I edit wording, not arithmetic, then approve or send back.

**US-4 Fail closed**  
As Pro Drive, I want a missing required figure to stop the draft, not to invent a number or send last month’s file.

**US-5 No personal dependency**  
As ops, I want the run to keep working if Bruce or James is away, and to stop if the service credential is revoked.

## 4. Functional requirements

1. The system must render one HTML report per client per calendar month using the sample layout: header, executive summary, Keeping you running, Moving you forward, Keeping you safe, Improvements across our client base, Looking ahead, footer.
2. The system must write `facts.json` before any narrative is generated.
3. The drafter must copy every tile, bar, and date from `facts.json`. It must not recount source records.
4. The executive summary and improvement bullets may be drafted by a model. Every number in that prose must already exist in `facts.json`.
5. Required numeric fields for v1 are: proactive tickets, service requests, incidents resolved, SLA percent, jobs and projects completed, alignment jobs. Optional fields that may be null: SharePoint storage percent and used/total, cyber incidents, risky staff count, shadow AI apps, next alignment audit date, next strategic meeting date.
6. A null optional field must omit that block or show a plain “not available this month” line. It must not show zero unless the source counted zero.
7. Month membership for ticket tiles is **resolved in the month**. The job must record `monthRule` as `resolved-in-month` and must not mix rules across clients. Time logged remains the Insights fallback rule.
8. The job must resolve the client’s vCIO name and email from the Clients list on `https://prodrive365.sharepoint.com/sites/ClientMonthlyReports`, falling back to ScalePad only if that list row is empty. The sample’s Chris Ross-Lewin line is not a default.
9. Cross-client delivered and planned lines must come from the SharePoint list Bruce named, once that list exists. If the list is empty, the section says so in one line.
10. The drafter must write only under `Reports/Ready for review/{Client}/{yyyy-MM}/`.
11. The send path must stay blocked until that client’s vCIO sets Approved.
12. The issued HTML and the month’s `facts.json` must be kept.
13. The client page must not name end users, print ticket IDs, or include another client’s figures.
14. Client-facing voice: **your** for the client’s environment.
15. UK English. Brand name Pro Drive. Branding 2026: black ground, Electric Green `#B1FF53`, logo, no other brand hues.
16. Sample HTML may be used as the visual control. Sample numbers must never be copied into a live draft.
17. Production must not call ScalePad MCP. Discovery and field mapping may use MCP in an interactive session.
18. Production ScalePad reads must use the ScalePad HTTP API with a Key Vault secret, read-only, dedicated administrator identity.
19. Huntress, Mimecast Human Risk, and Inforcer fields must be read from those systems, or from a ScalePad connection that a live test has shown returns the same count. Until that test exists, those fields stay optional.
20. A failed source must mark that field `unavailable` and notify ops. It must not reuse the previous month.
21. The job must be re-runnable for the same client and month without creating a second Approved file.
22. Secrets must not be stored in this repo, in the HTML, or in `facts.json`.

### Facts contract (minimum)

```json
{
  "schemaVersion": "2.0",
  "accountName": "Quest Fund Placement",
  "monthKey": "2026-11",
  "monthLabel": "November 2026",
  "monthRule": "resolved-in-month",
  "vcioName": null,
  "vcioEmail": null,
  "tiles": {
    "proactiveTickets": null,
    "serviceRequests": null,
    "incidentsResolved": null,
    "slaPercent": null,
    "sharepointPercent": null,
    "sharepointUsedGb": null,
    "sharepointTotalGb": null,
    "jobsProjectsCompleted": null,
    "alignmentJobs": null,
    "cyberIncidents": null,
    "riskyStaffCount": null,
    "shadowAiApps": null
  },
  "improvements": [],
  "crossClientDelivered": null,
  "crossClientPlanned": null,
  "nextAlignmentAuditDate": null,
  "nextStrategicMeetingDate": null,
  "sources": {},
  "runId": ""
}
```

Null means not collected. Zero means the source counted zero.

## 5. Non-goals

- Auto-send, even after approval.
- Tying the monthly run to ScalePad MCP, Cursor, or one person’s Copilot session.
- Reviving `Generate-ClientValueAddReport.ps1`.
- A second HTML generator beside this template.
- Publishing Mimecast’s detailed Human Risk report unless that client asks for it. The tile is a count.
- NPS, quotes declined, and noisiest device/user on v1. Bruce listed them on the first Loop table; they are not on the HTML sample.
- Multi-client rollout before one vCIO-approved live report exists.
- Using the Hartley & Shaw sample figures as Quest or any live client.

## 6. Design considerations

The HTML sample is the UI. One template. Dark email-safe tables, 600px container, Electric Green tiles. Brief: [design-brief-monthly-service-report.md](../design/design-brief-monthly-service-report.md). Do not restyle the sample to match the old Quest August page.

Footer contact is that client’s vCIO. Helpdesk line on the Quest August sample was 0330 124 3598; the Bruce sample uses 01483 209 900. Use the current client-facing catalogue line unless James names a different number.

## 7. Technical considerations

| Layer | Choice |
|-------|--------|
| Discovery | ScalePad MCP `https://mcp.scalepad.com/mcp` in an interactive session only |
| Unattended ScalePad reads | `https://api.scalepad.com` with `x-api-key` from Key Vault |
| Existing Autotask counter | Insights `facts.json` on ClientMonthlyReports, used as fallback and as the match test |
| Other sources | Huntress, Mimecast Human Risk export, Inforcer, SharePoint lists |
| Schedule | Azure Automation or equivalent Pro Drive job, first working day after month close |
| Draft store | ClientMonthlyReports `Ready for review` |
| Narrative | One scheduled drafter; model writes prose only |
| Identity | Dedicated ScalePad admin + Azure managed identity for SharePoint/Key Vault. No user refresh tokens in the job |

ScalePad API default limit is 50 requests / 5 seconds. Pagination is cursor-based and not atomic; the job must page to completion and record `total_count`.

MCP is not connected in the 22 Dec 2026 Cursor session that wrote this PRD. Live field coverage is untested.

Known risks: ScalePad ticket categories may not match Pro Drive’s proactive / alignment maps; SLA flags on ScalePad may not match Autotask helpdesk SLA; MCP write tools exist (`execute_write`) and must stay unused; a personal API key dies if that user is deactivated.

Rollback: disable the month schedule. Leave Insights scorecards and the ClientMonthlyReports site in place. Do not send drafts.

## 8. Success metrics

| Metric | Target |
|--------|--------|
| Facts completeness | 1 of 1 pilot `facts.json` with required fields present or explicitly unavailable |
| Number match | 100% of draft figures equal `facts.json` |
| Source match | Required tiles match a manual Autotask count for the same month rule |
| Unattended | 1 of 1 month runs with no interactive login |
| vCIO review | Approver finishes in 15 minutes or less, zero tile edits |
| Send gate | 1 of 1 sends has that client’s vCIO approval record |
| Isolation | 0 drafts containing a second client’s name or figures |
| Secret scan | 0 keys in repo, HTML, or facts |

## 9. Signed answers (22 Dec 2026)

James replied **Go**. Answers:

1. Spine: **A**
2. Month rule: **A** originally (time logged). **Changed 22 Dec 2026 to resolved-in-month** after the ScalePad time test failed.
3. SharePoint storage: **C** (omit until proven)
4. Keeping you safe: **A** (include a tile when the read works)
5. First live client: **A** (Quest Fund Placement)
6. vCIO after Quest: **A** (Clients list)

WorkIQ on the narrative path stays unsigned and unused.
