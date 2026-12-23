# ScalePad API investigation: Quest September 2026

**Date:** 22 Dec 2026  
**Question:** Where did the match test get stuck, and what can the ScalePad API actually do for the monthly report?  
**Secret handling:** Key read from Key Vault. Key not written here.

## Where the first test got stuck

The first test treated ScalePad as failed because created / closed / updated counts were about 190, against Insights 32.

That comparison used the wrong month membership. Insights counts tickets with **time logged in the month**. ScalePad ticket list can filter created, updated, resolved, and closed. It cannot filter time logged in the month.

A second pass showed ScalePad **does** hold the same 32 Autotask tickets. All 32 Insights ticket numbers are in the Quest tickets **updated** in September. Created-in-September missed 5 older tickets that still had September time. Closed-in-September missed 2.

So the stuck point is time, not missing tickets.

## What worked

| Check | Result |
|-------|--------|
| Key Vault read + `GET /core/v1/clients` | Quest Fund Placement Ltd found |
| Autotask PSA integration | Present, primary for `TICKET` |
| Ticket lineage | `vendor.brand_name` = Autotask PSA |
| Ticket number | Field `ticket_number` matches Autotask numbers |
| 32 Insights tickets | All present on ScalePad |
| Category / source / board | Autotask-like values sync through |
| Alignment source | `source` = `Alignment Work` is present on the September updated set |
| Jobs board | `04. Jobs` is present |

If the 32 tickets are already known, ScalePad category, source, and board can support the same tile split Insights uses:

- 4 incident tickets
- 23 service-request tickets
- 3 job tickets
- 2 proactive tickets (`Compliance Audit` / TAM review, and Pre-Sales queue)
- 0 alignment tickets in that 32

That classification match is **not** a pass for the monthly job. The job still has to find those 32 without Insights.

## Limitations found

1. **No public time-entry list in Core OpenAPI.** Official Core paths are clients, contacts, contracts, hardware, SaaS, sites, members, opportunities, product catalog, integrations, and tickets. There is no documented `/time-entries` resource.

2. **Undocumented `GET /core/v1/service/time-entries` returns empty.** Live call: HTTP 200, `total_count` 0, for the whole account and for Quest. Time is not available to apply `time-logged-in-month`.

3. **`duration.minutes_worked` is 0 on every Quest September ticket checked.** The duration object is populated for close/resolve minutes, so the field exists and is simply not carrying Autotask time.

4. **Ticket list month filters are lifecycle dates only.** Created, updated, responded, planned, resolved, closed. None of those equals time logged in the month. Updated-in-September is a 200-ticket superset of the 32.

5. **`filter[ticket_number]` returned 0** even for ticket numbers that exist on the list payload. Lookup by ticket number is not usable from this test.

6. **Documented ticket `category` enum does not match live Autotask sync.** Docs show `INCIDENT` / `SERVICE_REQUEST`. Live values are paths such as `Incident > Networking > Network Performance`.

7. **Lifecycle Manager reports returned 403.** `GET /cs/v1/reports/tickets`, `/service`, and ticket history: “You do not have permission to perform this action.” Those reports mention time-entry board filters, but this key cannot call them.

8. **Core API is US-hosted.** `https://api.scalepad.com` served this tenant. `https://eu.api.scalepad.com/core/v1/clients` returned 404.

9. **API key is tied to a named Administrator.** ScalePad docs: if that user is deactivated or loses Administrator, the key stops. Rate limit 50 requests / 5 seconds. Cursor pagination is not atomic.

10. **SLA is incomplete.** On the 200 tickets updated in September, 27 had `sla` null. First-response flags exist on many support tickets. That is not yet proven equal to Insights first-response SLA.

## What this means for the product

- ScalePad can identify the Quest tickets and carry Autotask category, source, board, and ticket number.
- ScalePad cannot currently select “tickets with time logged in September.”
- Until time entries sync, or Lifecycle Manager reports become callable and are proven, ticket tiles stay on Insights.
- A later retest is worth doing only after ScalePad shows non-zero time entries or a permitted tickets/service report for September.

## Evidence commands

Read-only GETs against `https://api.scalepad.com` with the ClientReports key. No writes. No MCP.
