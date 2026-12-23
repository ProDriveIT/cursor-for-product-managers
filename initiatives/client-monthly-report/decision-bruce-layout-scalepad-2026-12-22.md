# Decision: Bruce layout, ScalePad data, unattended run

**Date:** 2026-12-22  
**Status:** Signed A on 22 Dec 2026. James accepted the recommendation: Bruce layout, ScalePad API for unattended reads, Insights fallback where ScalePad does not match Autotask.  
**Trigger:** James asked to productise Bruce’s design after the work was handed to Bruce and returned with a Loop note and HTML sample.  
**Sources:** [inputs](./inputs/README.md), [PRD](./prd/prd-bruce-monthly-service-report.md)

## What is already decided

The outcome is a monthly client-facing report. That client’s vCIO approves it before send. Numbers are copied from a facts file. A model does not count tickets. Archived `reporting-client` stays dead. Quest remains the named pilot until James names a different first live client.

## What Bruce’s handover changes

| Topic | Signed / working path (Sep 2026) | Bruce handover (Dec 2026) |
|-------|----------------------------------|---------------------------|
| Layout | Quest August HTML: light page, hours, insight cards | Dark email HTML: Keeping you running / Moving you forward / Keeping you safe / Looking ahead |
| Data path | Autotask → Azure Insights `facts.json` | ScalePad MCP and its connections, plus Huntress, Mimecast, Inforcer, WorkIQ, SharePoint |
| Operator | Bruce as Quest vCIO | That client’s vCIO, whoever holds the seat |
| Run | Cowork or Reporting Agent drafts after facts land | Must run unattended, with no dependency on one person’s Cursor or Copilot login |

The commercial job is unchanged: the buyer can see paid-for work when ticket volume is low.

## Recommendation

Accept Bruce’s **layout and field list** as the product UI. Use ScalePad as the **discovery and mapping surface**. Do **not** run production on ScalePad MCP.

1. **Layout.** Ship the HTML sample as the one template. Do not keep the Quest August page as the client artefact. Sample figures stay labelled as sample.
2. **Facts still lock numbers.** A scheduled job writes one `facts.json` per client per month. The drafter copies figures. It does not recount.
3. **ScalePad MCP is for mapping, not for the monthly run.** MCP 2.0 signs in as a ScalePad user. ScalePad’s own docs say that does not establish unattended service-account MCP access. A Cursor or Copilot session tied to Bruce or James fails the “not tied to a specific user” rule.
4. **Unattended reads use the ScalePad API** (`https://api.scalepad.com`, `x-api-key`) with a dedicated Pro Drive ScalePad administrator identity. The key lives in Azure Key Vault. The job is read-only.
5. **Where ScalePad already syncs Autotask, prefer ScalePad.** Where a field is missing or disagrees with a manual Autotask count, keep the existing Insights facts path for that field. Do not invent a third counter.
6. **Huntress, Mimecast Human Risk, and Inforcer** stay separate reads until a live ScalePad connection is shown to return the same count. The Loop names those sources. Do not assume MCP covers them.
7. **vCIO gate stays.** Draft lands in Ready for review. Send is blocked until that client’s vCIO records approval. No auto-send.
8. **One drafter.** After facts exist, one scheduled drafter writes the HTML. Cowork remains a prompt lab. Do not staff Cowork and a Studio agent in parallel.

Evidence that would change this:

- ScalePad publishes supported unattended MCP auth that is not bound to a named person. Then MCP can be re-tested as the runner.
- A live ScalePad ticket pull for one Quest month matches a manual Autotask count on the Bruce tiles. Then Insights can stop counting those tiles.
- Bruce says the Quest August layout must stay. Then this recommendation fails and the Sep PRD remains the UI.

## Signed answers (22 Dec 2026)

James replied **Go** to the recommended set.

| Question | Choice |
|----------|--------|
| Spine | A. Bruce layout, ScalePad API unattended, Insights fallback |
| Month rule | A. Tickets with time logged in the month. **Changed 22 Dec 2026:** James signed resolved-in-month after ScalePad could not apply the time rule. |
| SharePoint storage | C. Omit until the source is proven |
| Keeping you safe | A. Include a tile when the source read works; omit it when it fails |
| First live client | A. Quest Fund Placement |
| vCIO after Quest | A. The vCIO named on the Clients list |
| WorkIQ on the narrative path | Not signed. Leave unused until named. |
| Design lock | James locked the Quest September page on 22 Dec 2026, then locked it again after the value-story changes. See [design/design-lock-2026-12-22.md](./design/design-lock-2026-12-22.md). |

## Ask

| Name | Choice | Date |
|------|--------|------|
| James Stock | A. Accept this recommendation | 2026-12-22 |
| James Stock | B. Production must call ScalePad MCP, even if a named user has to stay signed in | |
| James Stock | C. Keep the 19 Sep path and treat Bruce’s HTML as a visual restyle only | |
