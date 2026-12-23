# Match test: Quest Fund Placement, September 2026

**Date:** 22 Dec 2026  
**Assumption:** B2  
**Month rule signed:** time logged in the month  
**ScalePad client:** Quest Fund Placement Ltd (`f02d4fb8-e4ce-4b9b-86d1-bebe356ee16e`)  
**Insights baseline:** `2026-01 reporting-kpi-automation/tests/output/client-monthly/Quest Fund Placement/2026-09/facts.json`  
**Secret handling:** Key read from `kv-pd-platform-reports`. Key not written to this file.

## Result

**Fail for ScalePad as the ticket counter.** Required ticket tiles stay on Insights.

The first counts used created / closed / updated as a stand-in for time logged. That was the wrong month rule. A later pass found all 32 Insights ticket numbers on ScalePad. The remaining blocker is time: `minutes_worked` is 0, documented Core API has no time-entry list, undocumented `/core/v1/service/time-entries` returns 0 rows, and Lifecycle Manager ticket reports return 403. Detail: [scalepad-api-limitations-2026-12-22.md](./scalepad-api-limitations-2026-12-22.md).

## Counts

| Tile | Insights (time logged in September) | ScalePad created in September | ScalePad closed in September | ScalePad updated in September |
|------|--------------------------------------|-------------------------------|------------------------------|-------------------------------|
| Distinct tickets | 32 | 188 | 193 | 200 |
| Incidents | 4 | 105 category strings starting Incident | 104 | 105 |
| Service requests | 23 | 77 category strings starting Service Request | 83 | 89 |
| Proactive | 2 | no Autotask proactive bucket on the ScalePad ticket | same | same |
| Jobs | 3 | 2–4 Job category strings, not time-filtered | same | same |
| Alignment | 0 | no Alignment Work source field seen | same | same |
| First-response SLA % | 100% of 22 eligible | 100% of ~170 with a flag | same | same |

ScalePad category strings do look like Autotask paths (`Incident > …`, `Service Request > …`). Mapping is not the first failure. The month rule is.

## Decision after the test

- Ticket tiles for v1 come from Insights `facts.json`.
- ScalePad remains available for discovery and for any later field that a new test shows matching.
- Do not draft from ScalePad ticket counts.
