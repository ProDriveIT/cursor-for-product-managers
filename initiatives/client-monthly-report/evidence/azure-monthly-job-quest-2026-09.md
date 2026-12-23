# Azure monthly job: Quest September 2026

**Date:** 23 Dec 2026  
**Job:** `623ec567-bf75-49b3-80ed-d7ae86b11020` on `aa-kpi-automation-prod`  
**Runbook:** `New-MonthlyClientReport` (PowerShell 7.2)  
**Identity:** managed identity  
**Secret handling:** Key read from `kv-pd-platform-reports`. Key not written here.  
**Send:** none

## Result

The unattended job wrote Quest September facts and a Bruce-layout draft into Ready for review.

| File | Path |
|------|------|
| Facts | `Reports/Ready for review/Quest Fund Placement/2026-09/facts-azure.json` |
| Draft | `Reports/Ready for review/Quest Fund Placement/2026-09/monthly-service-report-azure.html` |

Local copies: [facts-quest-2026-09-azure.json](./facts-quest-2026-09-azure.json), [quest-2026-09-azure.html](./quest-2026-09-azure.html).

James accepted the September client-wide sentences on 23 Dec 2026. The job copied those two list rows onto the page.

## Live ScalePad counts on 23 Dec

The 22 Dec locked draft used 193 resolved tickets. This run counted **195**. Two extra resolved tickets changed the tiles.

| Tile | 22 Dec locked draft | 23 Dec Azure job |
|------|--------------------:|-----------------:|
| Resolved tickets | 193 | 195 |
| Proactive | 38 | 39 |
| Service requests | 69 | 69 |
| Incidents | 51 | 52 |
| Jobs | 5 | 5 |
| Alignment | 3 | 3 |
| SLA | 100% of 170 | 100% of 171 |

Every figure on the Azure HTML matches `facts-azure.json`. Huntress, Mimecast, Inforcer, and storage stayed blank. Next vCIO date stayed omitted.

## What this run does not finish

- Improvement bullets are sanitised ScalePad ticket summaries, not the locked client rewrite.
- Copilot is not yet the vCIO review surface.
- Key revoke is still deferred.
- Nothing was sent.
