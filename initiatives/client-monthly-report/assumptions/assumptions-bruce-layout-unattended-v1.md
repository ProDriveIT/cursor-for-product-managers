# Assumptions: Bruce layout, unattended monthly report

**Topic:** Bruce layout monthly report  
**Version:** v1  
**Date:** 2026-12-22  
**Target opportunity:** The client can see last month’s paid-for work in Bruce’s layout, and that client’s vCIO can approve it without rebuilding numbers.  
**Leading solution:** Unattended facts job, ScalePad API where it matches, Insights fallback, one drafter, vCIO gate.  
**Prior map:** [assumptions-quest-value-visibility-v1.md](./assumptions-quest-value-visibility-v1.md) still applies to buyer recall. This page adds the Dec handover risks.

## Assumption log

| ID | Category | Assumption | Evidence | Importance | Evidence known | LoFA |
|----|----------|------------|----------|------------|----------------|------|
| B1 | Feasibility | ScalePad API ticket reads can fill proactive, service request, incident, SLA, jobs, and alignment tiles for one client month | Loop names ScalePad. Public API lists tickets, SLA flags, and categories. Live Pro Drive pull not run | High | Weak | Yes |
| B2 | Feasibility | Those ScalePad tiles match a manual Autotask count for the same month rule | Insights already counts Autotask. ScalePad category map is untested | High | Weak | Yes |
| B3 | Viability | A dedicated ScalePad administrator identity and Key Vault key can run with no named person’s daily login | 23 Dec 2026: Automation managed identity read the vault, ScalePad returned Quest, and the monthly job wrote facts-azure.json. Revoke still untested | High | Medium | Yes |
| B4 | Feasibility | Huntress, Mimecast, and Inforcer counts can be read without a personal mailbox session | Loop names those sources. No live connector test in this write-up | High | Weak | No |
| B5 | Usability | That client’s vCIO can review the Bruce HTML in 15 minutes with zero tile edits | Same bar as Quest A3. No observed session on this layout | High | Weak | No |
| B6 | Ethical | Risky-staff appears as a count only, with no names | Sample shows a count. Mimecast detailed report stays out unless the client asks | High | Medium | No |
| B7 | Desirability | The buyer can name two non-break-fix items from this layout | Unchanged from A1. Still no buyer quote | High | Weak | No |

## Test cards

### B2: ScalePad vs Autotask (run first)

- **Method:** One client, one closed month. Pull ScalePad tickets. Count with the agreed month rule. Diff against a manual Autotask count and against Insights `facts.json` if that file exists.
- **Success:** Required tiles match. A mapping bug passes only after the rule is written down and the recount matches.
- **Fail:** Unexplained difference. Do not draft. Keep Insights as the counter for that tile.

### B3: Unattended identity

- **Method:** Run the facts job with the service identity only. Confirm no Cursor MCP session and no user refresh token.
- **Success:** `facts.json` lands. Revoking the service key stops the next run.
- **Fail:** The job needs Bruce or James to sign in. Stop. Do not call that unattended.

### B1: Field coverage

- **Method:** For the same client month, list which PRD fields ScalePad returned, which needed another source, and which were empty.
- **Success:** Every required field has a named source.
- **Fail:** A required field has no source. It cannot ship as a guessed number.

## Results

**B2 — 22 Dec 2026 — Fail on month membership; ticket identity holds.** Quest September 2026. Insights counted 32 tickets with time logged. All 32 ticket numbers are on ScalePad. ScalePad cannot select that set from time: `minutes_worked` is 0, time-entries returns 0 rows, CS reports return 403. Detail: [evidence/scalepad-api-limitations-2026-12-22.md](../evidence/scalepad-api-limitations-2026-12-22.md).

**Month rule change — 22 Dec 2026.** James signed resolved-in-month. ScalePad then counted 193 Quest tickets resolved in September. Facts: [evidence/facts-quest-2026-09-scalepad.json](../evidence/facts-quest-2026-09-scalepad.json).

**B3 — identity read pass, 23 Dec 2026.** Job `22ec920c-a549-4b2b-8ecf-4d10d1630555` on `aa-kpi-automation-prod` used managed identity only. Vault read ok. ScalePad `GET /core/v1/clients` returned HTTP 200, 30 clients, Quest Fund Placement Ltd. Job output had no key. Detail: [evidence/b3-unattended-identity-2026-12-23.md](../evidence/b3-unattended-identity-2026-12-23.md).

**B3 — monthly facts pass, 23 Dec 2026.** Job `623ec567-bf75-49b3-80ed-d7ae86b11020` wrote `facts-azure.json` and the Bruce-layout draft to Ready for review with managed identity only. Detail: [evidence/azure-monthly-job-quest-2026-09.md](../evidence/azure-monthly-job-quest-2026-09.md).

**B3 — still open.** Revoke is deferred: no non-prod key, and disabling the live ClientReports key would break the next run.

ScalePad MCP was not used for this test.
