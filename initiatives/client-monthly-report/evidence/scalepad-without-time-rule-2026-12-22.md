# What ScalePad can produce if the time rule is dropped

**Date:** 22 Dec 2026  
**Client tested:** Quest Fund Placement Ltd, September 2026  
**Key:** ClientReports, read-only  
**Month rule used here:** tickets **resolved** in the month, unless noted

Dropping time lets ScalePad count tickets. It does not let ScalePad produce the full Bruce page.

## Ticket tiles ScalePad can fill on its own

Using resolved-in-September, ScalePad returned **193** Quest tickets.

| Tile | ScalePad resolved-in-September | Notes |
|------|--------------------------------|-------|
| All resolved tickets | 193 | Closed-in-September was also 193. Created-in-September was 188. |
| Jobs | 5 | Board `04. Jobs` or category contains Job |
| Alignment | 3 | `source` = `Alignment Work` |
| Proactive | 1 | TAM review / Compliance Audit / Pre-Sales. This map is incomplete against Autotask proactive categories. |
| Incidents | 105 | Category starts with `Incident`. Includes monitoring and unclassified noise. |
| Service requests | 73 | Category starts with `Service Request`, excluding jobs / alignment / proactive heuristics |
| First-response SLA | 100% of 170 tickets with a flag | 23 resolved tickets had `sla` null |

These figures are internally consistent ScalePad counts. They are a different report from Insights September, which counted 32 tickets with time logged.

Noise on the resolved set: 49 tickets were Security Monitoring, Alert, Alert Triage, or `REQUIRES CLASSIFICATION`. Only 18 had `Customer Visible` in the category path.

Improvement text can be drafted from ticket `summary` on jobs, alignment, and TAM tickets. September resolved set had 9 such candidates, all with a summary. A model may rewrite that text. It must not invent counts.

## Full Bruce page: what ScalePad can and cannot complete

| Report field | From ScalePad API with this key? | Evidence |
|--------------|----------------------------------|----------|
| Client name | Yes | `Quest Fund Placement Ltd` |
| Proactive / service requests / incidents / jobs / alignment | Yes, if month rule is created, resolved, or closed | Counts above |
| SLA percent | Yes, for tickets that carry `sla.is_response_in_sla` | 170 of 193 |
| Improvement bullets | Partial | Summaries exist; needs a drafter |
| Executive summary | Partial | Needs a drafter; numbers must come from facts |
| vCIO / account manager name and email | No | Client record has name, domain, contact count, hardware count. No owner. `GET /core/v1/contacts` and `/members` returned 404. |
| SharePoint storage % and GB | No | SaaS list returns 13 Quest SaaS assets, not mailbox/SharePoint GB used |
| Cyber incidents | No | No Huntress count on Core ticket/hardware payloads tested |
| Risky staff | No | No Mimecast Human Risk count |
| Shadow AI apps | No | SaaS assets are licensed products, not unsanctioned AI apps |
| Cross-client delivered / planned | No | `PD Client Wide work` is not in the 30 ScalePad clients |
| Next alignment audit | No | `/cs/v1/meetings` returned 403 |
| Next strategic meeting | No | `/cs/v1/meetings` returned 403 |
| Hours / time logged | No | Already proven empty |

Other Core reads that work, but are not Bruce tiles: 56 hardware assets, 6 sites, 37 contracts, 290 opportunities.

## Straight answer

If time is dropped, ScalePad can produce a **ticket-and-SLA facts file** for one client and one month, using resolved or closed dates, plus ticket summaries for improvement wording.

ScalePad cannot produce the complete Bruce HTML. Storage, Keeping you safe, cross-client lines, looking-ahead dates, and the footer contact still need other sources. Lifecycle Manager meetings and initiatives are forbidden to this key.

A ScalePad-only ticket report would also change the story: September resolved tickets are 193, not 32. James signed resolved-in-month on 22 Dec 2026. The Quest draft uses that rule.
