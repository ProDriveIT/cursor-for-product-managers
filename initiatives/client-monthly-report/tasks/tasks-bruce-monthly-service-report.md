# Tasks: Monthly client service report (Bruce layout)

**Source PRD:** [prd-bruce-monthly-service-report.md](../prd/prd-bruce-monthly-service-report.md)  
**Status:** Sub-tasks expanded after James replied **Go** on 22 Dec 2026.  
**Signed:** Decision A. Month rule = resolved in the month (changed 22 Dec 2026 after the time-logged test failed). Storage omitted until proven. Keeping you safe tiles included when the read works. First live client = Quest Fund Placement. Later vCIO = Clients list.

Engineering stays out of this PM folder. Build in `2026-01 reporting-kpi-automation` after the match test. Do not revive archived `reporting-client`. Do not open a second HTML generator.

## Relevant files

- `initiatives/client-monthly-report/inputs/monthly_service_report_sample.html` — layout control
- `2026-01 reporting-kpi-automation/tests/output/client-monthly/Quest Fund Placement/2026-09/facts.json` — Insights baseline for the match test
- `2026-01 reporting-kpi-automation/Runbooks/Modules/Insights-Rules.psm1` — Autotask category maps
- Key Vault `kv-pd-platform-reports` secret `ScalePad-ClientReports-ApiKey`
- ClientMonthlyReports SharePoint site: Clients list, Ready for review, Sent

### Notes

- Task 2 is the kill switch. If ScalePad cannot match Autotask, those tiles stay on Insights.
- Task 4 waits on a passing facts file.
- Task 5 waits on Bruce as Quest vCIO.

## Tasks

- [x] 0.0 Create feature branch in the engineering repo
  - [x] 0.1 Create and checkout `feature/bruce-monthly-service-report` in `2026-01 reporting-kpi-automation`
- [x] 1.0 Record James’s answers on the decision note and PRD questions
  - [x] 1.1 Sign decision A on 22 Dec 2026
  - [x] 1.2 Record month rule A, storage C, Keeping you safe A, first client A, later vCIO A
  - [x] 1.3 Update the canonical path to the signed spine
- [x] 2.0 Prove ScalePad ticket tiles against a manual Autotask count for one client month (assumption B2)
  - [x] 2.1 Read the ScalePad key from Key Vault without writing it to disk or chat
  - [x] 2.2 Resolve the ScalePad client id for Quest Fund Placement
  - [x] 2.3 Pull Quest tickets for September 2026 and record category, type, SLA, and minutes worked
  - [x] 2.4 Apply month rule `time-logged-in-month` as far as ScalePad fields allow
  - [x] 2.5 Diff ScalePad counts against Insights `facts.json` for Quest September 2026
  - [x] 2.6 Write pass/fail per tile on the assumptions page. Failed tiles stay on Insights
  - [x] 2.7 Record James’s 22 Dec 2026 change: month rule is now resolved-in-month
- [x] 3.0 Prove the unattended Key Vault read (assumption B3)
  - [x] 3.1 Store the replacement ScalePad key in `kv-pd-platform-reports`
  - [x] 3.2 Grant Key Vault Secrets User to `aa-kpi-automation-prod`, Dataverse, and Power Virtual Agents Service
  - [x] 3.3 Read the secret with the Automation managed identity, not a named admin login
  - [x] 3.4 Confirm a ScalePad clients call succeeds with that identity and fails after the key is disabled in a non-prod check, or record why that revoke test is deferred. Clients call passed 23 Dec 2026. Revoke deferred: no non-prod key; live disable would stop the next run. Evidence: [b3-unattended-identity-2026-12-23.md](../evidence/b3-unattended-identity-2026-12-23.md)
- [x] 4.0 Write `facts.json` schema 2.0 and one Bruce-layout draft whose figures match that file
  - [x] 4.1 Define schema 2.0 with signed month rule and omitted storage fields
  - [x] 4.2 Fill required tiles from ScalePad resolved-in-month for Quest September 2026
  - [x] 4.3 Render one Quest HTML draft from the sample layout
  - [x] 4.4 Check every draft figure equals `facts.json`
  - [x] 4.5 James locks the Quest September design on 22 Dec 2026
  - [x] 4.6 Apply the value-story copy and lock the page again on 22 Dec 2026
- [ ] 5.0 That client’s vCIO approves one draft; send stays human-gated
  - [x] 5.1 Place the draft in Ready for review
  - [ ] 5.2 Bruce reviews as Quest vCIO
  - [ ] 5.3 Record approval. Do not send from the job
