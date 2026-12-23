# Client monthly report: canonical path (SSOT)

**Decision date:** 2026-12-22  
**Supersedes for this product:** 19 Sep 2026 Insights-only path, which remains the **fallback counter**  
**Vault twin:** [ProDriveIT/GitHub-Repos — 00 Meta/Client-Monthly-Report-Canonical-Path.md](https://github.com/ProDriveIT/GitHub-Repos/blob/main/00%20Meta/Client-Monthly-Report-Canonical-Path.md)  
**Signed decision:** [decision-bruce-layout-scalepad-2026-12-22.md](./decision-bruce-layout-scalepad-2026-12-22.md)  
**Month rule (22 Dec 2026):** tickets resolved in the month. Insights time-logged remains the fallback counter.

## Canonical delivery path (only)

```text
ScalePad API (tiles that match Autotask) + Insights Autotask facts (fallback)
        → facts.json
        → one drafter, Bruce HTML layout
        → vCIO approve
        → human-gated send
```

| Layer | Location | Role |
|-------|----------|------|
| Unattended ScalePad reads | `https://api.scalepad.com` with Key Vault secret `ScalePad-ClientReports-ApiKey` in `kv-pd-platform-reports` | Preferred source where a live match test passes |
| Fallback numbers | [GitHub-Repos `reporting-kpi-automation`](https://github.com/ProDriveIT/GitHub-Repos/tree/main/10%20Projects/2026-01%20reporting-kpi-automation) Insights `facts.json` | Counter for any tile ScalePad cannot match |
| Draft + sign-off | [GitHub-Repos `agent-ecosystem-copilot`](https://github.com/ProDriveIT/GitHub-Repos/tree/main/10%20Projects/2026-09%20agent-ecosystem-copilot) | One drafter; draft ≠ send |
| Product / pilot | This initiative | Quest Fund Placement; Bruce vCIO; Danny TAM; James ops |
| Layout | [inputs/monthly_service_report_sample.html](./inputs/monthly_service_report_sample.html) | One client HTML template |

ScalePad MCP is discovery only. Production must not call MCP.

## Dead / do not resume

| Path | Status | Agent rule |
|------|--------|------------|
| [GitHub-Repos `90 Archive/2026-01 reporting-client`](https://github.com/ProDriveIT/GitHub-Repos/tree/main/90%20Archive/2026-01%20reporting-client) | **Superseded** | Do not continue, extend, revive, or restore to `10 Projects` |
| `Generate-ClientValueAddReport.ps1` + launch `.bat`s | **Superseded** | Do not run, copy, or rebuild |

## Alive but not this product

Internal KPI scorecards, engineer HTML reports, and EHAN / KPI Analysis Assistant are **internal numbers** surfaces — not the client monthly proof-of-value report.

## Related

- [1-pager](./prd/1-pager-client-monthly-report.md)
- [Bruce layout PRD](./prd/prd-bruce-monthly-service-report.md)
- [Prior art inventory](./prior-art-github-repos.md)
