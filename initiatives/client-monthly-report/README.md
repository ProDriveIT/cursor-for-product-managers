# Client Monthly Report

**Status:** Design locked again 22 Dec 2026 after the value-story changes. Quest September internal draft. Not for send.  
**Timeline:** One named client, one closed month. Facts match before any live draft.  
**Owner:** James Stock (ops). Approver: that client’s **vCIO**.  
**Pilot (signed 20 Sep):** Quest Fund Placement · TAM Danny Bray  
**Design source:** [inputs](./inputs/README.md) (Bruce Loop notes + HTML sample)  
**Working PRD (current draft):** [prd/prd-bruce-monthly-service-report.md](./prd/prd-bruce-monthly-service-report.md)  
**Key store runbook:** [runbooks/store-scalepad-clientreports-key.md](./runbooks/store-scalepad-clientreports-key.md)  
**Decision (signed A, 22 Dec):** [decision-bruce-layout-scalepad-2026-12-22.md](./decision-bruce-layout-scalepad-2026-12-22.md)  
**Prior PRD:** [prd/prd-monthly-client-service-report.md](./prd/prd-monthly-client-service-report.md) (Quest layout, 28 Sep)  
**1-pager:** [prd/1-pager-client-monthly-report.md](./prd/1-pager-client-monthly-report.md) (approved A, 20 Sep)  
**Canonical path (still in force):** [canonical-path.md](./canonical-path.md)  
**Company context:** [../../company-level-context/prodrive-context.md](../../company-level-context/prodrive-context.md)

This is the existing work-order #2 initiative. It is not a second reporting product. `client-facing-reports` still redirects here.

## Initiative goal

Send each in-scope client a monthly HTML report that shows the work they paid for, including work they do not feel as tickets. That client’s vCIO approves the draft before send.

Bruce’s December design is the client page: executive summary, Keeping you running, Moving you forward, Keeping you safe, improvements across the client base, looking ahead.

The run must work with no named person signed in. Production must not depend on Bruce’s or James’s ScalePad, Cursor, or Copilot session.

## Current status

- [x] Prior art and 19 Sep canonical path
- [x] Quest Phase 1 approved (James 19 Sep, Bruce 20 Sep)
- [x] Quest-layout PRD, facts contract, ClientMonthlyReports site (Sep)
- [x] Bruce Loop notes and HTML sample captured (22 Dec)
- [x] Bruce layout PRD, design brief, assumptions, parent tasks
- [x] James signs the 22 Dec decision (A) and answers month rule, storage, Keeping you safe, first live client
- [x] ScalePad vs Autotask match test (assumption B2) — Fail on time logged. Ticket identity holds
- [x] Month rule changed to resolved-in-month (22 Dec 2026)
- [x] Quest September ScalePad facts and Bruce-layout internal draft
- [x] James locks the Quest September design (22 Dec 2026)
- [x] Incident rule changed so monitoring and unclassified tickets are not counted as incidents
- [x] Value-story copy applied and design locked again (22 Dec 2026)
- [x] ClientMonthlyReports lists read; Quest TAM date written; draft placed in Ready for review (23 Dec 2026)
- [x] Quest September SharePoint demo populate: Clients email, September messages, demo HTML in Ready for review (23 Dec 2026)
- [x] Unattended service identity test (assumption B3) — Automation managed identity read the vault and ScalePad returned Quest, 23 Dec 2026
- [x] Unattended Azure job wrote Quest September facts and draft to Ready for review, 23 Dec 2026. Key revoke still deferred
- [ ] One vCIO-approved live report
- [ ] Buyer recall test

## What changed on 22 Dec

James handed back the work Bruce had been holding. Bruce’s proof-of-concept is a dark Branding 2026 email HTML. The Loop maps most tiles to ScalePad, storage and Shadow AI to Inforcer, cyber incidents to Huntress, and risky staff to Mimecast.

ScalePad MCP is the right tool to **discover and map** those connections. It is the wrong production runner: MCP 2.0 authenticates as a signed-in ScalePad user, and ScalePad’s docs do not establish unattended service-account MCP access. The proposed production path is the ScalePad HTTP API with a dedicated administrator key in Key Vault, Insights as fallback where ScalePad does not match Autotask, one drafter, vCIO approval, human send.

Hartley & Shaw figures in the HTML are sample data.

## Folder structure

- **[inputs/](./inputs/)**: Bruce Loop PDF, HTML sample, transcription
- **[user-interviews/](./user-interviews/)**: discovery snapshots
- **[opportunities/](./opportunities/)**: Quest value visibility v1
- **[assumptions/](./assumptions/)**: Quest v1 and Bruce unattended v1
- **[solutions/](./solutions/)**: Quest v1
- **[design/](./design/)**: Quest brief (history) and Bruce HTML brief
- **[prototype/](./prototype/)**: Bruce HTML sample as design control
- **[prd/](./prd/)**: 1-pager, Quest PRD, Bruce layout PRD
- **[tasks/](./tasks/)**: parent tasks
- **[runbooks/](./runbooks/)**: click-by-click ops steps (Key Vault store for the ScalePad key)

## Constraints

- HTML artefact. vCIO approve. Human send. No auto-send.
- Numbers from a facts file. Models do not count.
- Do not revive `90 Archive/2026-01 reporting-client`.
- Do not open a parallel HTML generator.
- ClientMonthlyReports was read live on 23 Dec 2026. Inventory: [evidence/sharepoint-lists-2026-12-23.md](./evidence/sharepoint-lists-2026-12-23.md).
- Quest September draft is in Ready for review. It is not approved and not sent.
- Quest September demo page, filled from the lists, is at [evidence/quest-2026-09-demo.html](./evidence/quest-2026-09-demo.html) and in Ready for review. It is not approved and not sent.

## Next step

Open `monthly-service-report-azure.html` in Ready for review. James accepted the September sentences. A person still needs to add the next Quest vCIO date. Improvement bullets on the Azure page are sanitised ticket summaries, not the locked rewrite. Do not send.
