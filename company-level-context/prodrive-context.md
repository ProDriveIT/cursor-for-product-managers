# Pro Drive — Company Context

**Status:** Grounded from GitHub org inventory (19 Sep 2026)  
**Last updated:** 2026-09-21  
**Owner:** James Stock (Integrator / Head of Operations)

This file is the grounding reference for Cursor skills in this workspace. Prefer short, factual bullets over marketing language. Proposed V/TO content is labelled **Proposed** until Rob / LT agrees it.

**Product map (goals A RTEM / B services / C external):** [`product-vision-and-strategy/product-map.md`](./product-vision-and-strategy/product-map.md)

**Sources reviewed:** `ProDriveIT/*` private + public repos, `Pro-Drive-IT-Limited/ProDrive-EOS`, Supporting Data `OPERATING-SYSTEM.md` / `50-eos` / `35-clients`, Agent Ops product STATUS docs, existing initiatives in this toolkit.

---

## 1. Who we are

| Field | Value |
|-------|--------|
| Company | **Pro Drive** (legal: Pro Drive IT Limited). Prose name: Pro Drive. GitHub: `ProDriveIT` (user) + org `Pro-Drive-IT-Limited` |
| What we sell | Managed IT for regulated professional services — MSP delivery (Service Desk + Professional Services + Tech/Cyber), strategic outsourced IT management, alignment / Inforcer baselines, vCIO / TAM cadence. Proven Process (**Proposed**): **Pro Drive 360** — Audit → Roadmap → Align → Enforce |
| Who buys | **Proposed List:** CEOs/CFOs of 20–100 seat businesses in central London or ~2 hours from Woking — **legal, financial services, accountancy** that want outsourced strategic IT management |
| Geography | UK (Woking / London catchment). M365: `prodrive365.sharepoint.com`, `prodriveit.co.uk` |
| Approximate size | ~10 people (LT Acc Chart draft). Leadership: Bruce Penson (Visionary / MD), James Stock (Integrator / Ops), Matt Taylor (Finance/Admin + Tech Success) |
| Commercial targets (Proposed V/TO) | FY25–26: MRR £90k, 12.5% adj. EBIT, 6 net new clients. 3-year (to Sep 2028): £3M revenue, 20% EBIT. 10-year: £20M / 20% EBIT; niche #20in10 = 200 legal/FS/accountancy firms by 2034 |

**Client packs in Supporting Data (`35-clients/`):** ashtead-engineering, goddards-landscape, msp-secretaries, principia-advisory, quest-fund-placement, stewart-and-co — plus live product clients not yet fully packed (Pixel Global, Brunner UK, David Shepherd Wildlife Foundation, CSC).

---

## 2. How we run the business today (EOS)

| Field | Value |
|-------|--------|
| EOS status | Chosen company OS. Prior adoption abandoned; re-adopting with external implementer. Hub/Lists alone rejected as L10 board after use test |
| Why prior attempt failed | (1) No SSOT — whiteboard/notes/Teams/SharePoint; (2) Bruce adapted process until it wasn’t EOS; (3) no implementer holding fidelity; (4) Department Traction became solo/passenger meetings |
| Visionary / Integrator | **Visionary: Bruce Penson.** **Integrator: James Stock** (also Hub technical operator). Decided 07-09-2026 |
| LT functional split (Proposed) | Bruce = Visionary + Sales & Marketing. James = Integrator + Operations (SD + PS + Tech/Cyber). Matt = Finance / Admin + Tech Success. Dual seats intentional at ~10 people |
| Third-party EOS implementer | **Rob Liddiard**, Mission Group (`rob@mission-group.co.uk`) |
| Focus Day | **1 Oct 2026** with Rob Liddiard — no dashboard. Supporting Data also lists Thu 17 Sep; treat 1 Oct as the dated Focus Day unless Rob says otherwise |
| Cadence | Monday Leadership L10 on https://eos.prodriveit.co.uk. L10 #1 ran **21 Sep 2026**. Friday Scorecard prep. Q4 Rocks set with Rob on **1 Oct** |
| KPI pipeline today | Autotask → Azure KPI / SharePoint Excels → management Scorecard → (planned) dashboard / Hub thin view |
| Hosting constraint | **Azure + Microsoft 365 + Copilot only.** Self-hosted in Pro Drive. No third-party SaaS OS tools for Traction |
| Peer / TruMethods | **Cancel Peer** (07-09-2026) to offset EOS year-one cost. TruMethods / ProDrive 360 = MSP delivery methods, not a second company OS |
| Pain / risk | Integrator admin + chase load; Bruce process drift; Matt update friction; scope → platform before L10 habit |

**EOS components — aspiration vs live:**

| Component | Live today? | In product ambition? |
|-----------|-------------|----------------------|
| Vision / V/TO | Proposed pack only | Yes — agree with Rob |
| Rocks / Issues / To-Dos / Scorecard | Live on https://eos.prodriveit.co.uk (Azure JSON). Spreadsheet still feeds some KPI actuals | Yes — CEOS/Azure L10 console (C′) |
| Level 10 meeting | Monday slot; L10 #1 ran 21 Sep 2026 | Yes (management → Technical Team dept) |
| Focus Days | Booked / in flight with Rob | Yes |
| People analyzer | BreatheHR for sensitive GWC | Hub = Acc Chart seats only |
| EOS Facilitator / EHAN / Reporting agents | Design in flight | Company OS agent trio (under EOS) |

---

## 3. Systems & data (source of truth)

| System | What it holds | Owner / notes |
|--------|---------------|---------------|
| **Autotask** | PSA — tickets, time, contracts, RTEM/RHEM inputs | Numbers spine for EHAN / Insights packs |
| **Datto RMM** | Device health / remote | Ops product key `datto_rmm` |
| **IT Glue (EU)** | Published desk docs; PDKB org `2915570`; client orgs | Git packs in `35-clients/` and `70-policy-and-procedures/PDKB/` mirror |
| **M365 / Entra / Intune** | Identity, tenants, CA, SharePoint | CIPP forks; Inforcer baselines |
| **ConnectSecure** | Vulnerability management | Platform projects in GitHub-Repos |
| **Huntress / Mimecast / LastPass / etc.** | Security stack | See Supporting Data `ops-products-catalog.yaml` |
| **BreatheHR** | People Analyser / GWC / formal reviews | Not Hub |
| **SharePoint Management Team Hub** | https://prodrive365.sharepoint.com/sites/ManagementTeam — rejected as L10 *board*; still candidate for Lists SoT after cutover |
| **Azure KPI / SharePoint Files Excels** | Computed Autotask KPIs / Insights packs | Feeding Scorecard + client reports |
| **DeskDirector** | End-user learning / portal | Guides tooling in Supporting Data |
| **GitHub** | Engineering + knowledge | See §6 |

**Scorecard layers (never mix answers):** (1) Azure/SharePoint KPI Excels = computed numbers; (2) Management Team EOS Lists = Leadership L10 thin view after cutover; (3) `60-team-management` YAML/CSV = engineer review evidence, not company Scorecard.

---

## 4. Locked work order (capacity)

**Set by James Stock, 2026-09-19.** Detail: [`product-vision-and-strategy/product-work-order.md`](./product-vision-and-strategy/product-work-order.md)

| Order | Product | Exit before next |
|-------|---------|------------------|
| 1 | EOS Operating Dashboard — L10-ready | Console usable for a real leadership L10 |
| 2 | Client monthly reports — one client, full HTML | Quest (or named pilot) complete HTML Pro Drive will show externally |
| 3 | Self-Service Travel — evidence sprint | Only after #1 and #2; then 1-Day Evidence Sprint → re-run PRISM |

Other live products (MSP minutes, SPAT, CE Mobile, Archiver, Standardiser, Inforcer portal) are **operational / core Estate Control** — maintain under change control; do not displace #1–#3 unless James reorders in writing. See [product map](./product-vision-and-strategy/product-map.md) for how they score on RTEM / services / external sales. **PD Performance Hub is killed** — replaced by EOS ([archive](../initiatives/archive/pd-performance-hub-summary.md)).

---

## 5. Product portfolio (threshold filter)

**Initiative threshold:** named users beyond James alone; shipped or near-shipped software; ongoing product intent (not a one-off project or platform-only repo).

**Commercial goals:** (A) reduce RTEM · (B) sell as services to clients · (C) longer-term sell outside MSP base — full map in [`product-map.md`](./product-vision-and-strategy/product-map.md).

### Active / priority initiatives

| Initiative | Status | Engineering home |
|------------|--------|------------------|
| [EOS Operating Dashboard](../initiatives/eos-operating-dashboard/) | Priority #1 — **live** at eos.prodriveit.co.uk; L10 #1 21 Sep; Q4 Rocks 1 Oct with Rob | `Pro-Drive-IT-Limited/ProDrive-EOS` |
| [Client Monthly Report](../initiatives/client-monthly-report/) | Priority #2 — Quest Phase 1 approved (Bruce A, 20 Sep); pack confirmation next | GitHub-Repos KPI automation + Reporting Agent |
| [Self-Service Travel](../initiatives/self-service-travel/) | Priority #3 — **live**, strategy HOLD | `prodrive-agent-ops` / Travel Entra app |

### Core commercial family — Estate Control

| Initiative | Status | Notes |
|------------|--------|-------|
| [SharePoint Standardiser](../initiatives/sharepoint-standardiser/) | **Core · Phase 0** | Design → audit spine for Align; elevates Archiver/SPAT/Inforcer into one story |
| [SharePoint Archiver](../initiatives/sharepoint-archiver/) | **Operational** | Quest, CSC, Pixel COMPLETE Aug 2026; MSP Org enrolled |
| [SharePoint Permissions Audit (SPAT)](../initiatives/sharepoint-permissions-audit/) | **Live** | Pixel Global `/c/pixel-global` in production use |
| [Self-Service Travel](../initiatives/self-service-travel/) | **Live** (also work-order #3) | Best near-term external (C) candidate |
| [Inforcer Alignment Portal](../initiatives/inforcer-alignment-portal/) | **Live (internal)** | Azure Static Web App; IT Glue remains SoR |
| [CE Mobile Status](../initiatives/ce-mobile-status/) | **Live** | Azure Automation 3×/day; dogfood + Brunner UK |

### Other productised offerings

| Initiative | Status | Notes |
|------------|--------|-------|
| [MSP Meeting Minutes](../initiatives/msp-meeting-minutes/) | **Live · stable v1.0** | CoSec vertical — **change freeze without James Stock input** |

### Killed

| Initiative | Status | Notes |
|------------|--------|-------|
| [PD Performance Hub](../initiatives/archive/pd-performance-hub/) | **Killed 2026-09-19** | Replaced by EOS Operating Dashboard / Scorecard path — do not resume |

### Below initiative threshold (track here only)

| Item | Why below bar |
|------|----------------|
| Directory Group Review | Local HTML report; no hosted product |
| Agent Ops platform | Shared identity / telemetry — platform, not a user product |
| CIPP / CIPP-API forks | Vendor multitenant tooling |
| EHAN / EOS Facilitator | Company OS agents — Facilitator under EOS initiative; Reporting under Client Monthly Report |
| One-off GitHub-Repos projects | Delivery / integrations — not productised |
| [`client-facing-reports/`](../initiatives/client-facing-reports/) | Stub redirect → `client-monthly-report` |

---

## 6. Products in flight (detail)

### A. EOS Operating Dashboard (order #1)

- **Intent:** Purpose-built Leadership L10 console (CEOS/Azure), not SharePoint Lists as the meeting board
- **Engineering:** https://github.com/Pro-Drive-IT-Limited/ProDrive-EOS
- **Practice notes:** https://github.com/ProDriveIT/Github-SupportingData/tree/main/50-eos
- **Current recommendation:** **C′** — live at https://eos.prodriveit.co.uk. Product sign-off after 3 L10s
- **Primary users:** James, Bruce, Matt; implementer Rob Liddiard
- **Success bar:** 5 consecutive pure-EOS L10s; Friday prep under 20 minutes
- **Initiative:** [`initiatives/eos-operating-dashboard/`](../initiatives/eos-operating-dashboard/)

### B. Client monthly reports (order #2)

- **Intent:** Auto-generated HTML monthly report — proactive work, initiatives, alignment, vCIO/TAM updates — so clients understand value when reactive tickets drop
- **Spine (signed 22 Dec 2026):** Bruce HTML layout; ScalePad API for unattended reads where tiles match Autotask; Insights `facts.json` fallback; one drafter; vCIO approve; human send. Archived `reporting-client` **superseded**. ScalePad MCP is discovery only.
- **Decision:** [`initiatives/client-monthly-report/decision-bruce-layout-scalepad-2026-12-22.md`](../initiatives/client-monthly-report/decision-bruce-layout-scalepad-2026-12-22.md)
- **Pilot:** Quest Fund Placement · vCIO Bruce · TAM Danny Bray · ops James
- **Initiative:** [`initiatives/client-monthly-report/`](../initiatives/client-monthly-report/)

### C. Self-Service Travel (order #3 — live, strategy HOLD)

- **Intent:** Client IT Contact books time-boxed geo sign-in; destination-lazy CA; home named location never written
- **Host:** `https://travel.prodriveit.co.uk` · Entra app `ProDrive-Travel` (not Agent Ops)
- **Live:** MSP Secretaries (Claire Kett, Philippa Keith); David Shepherd (Natalie Archer, Katie Abbott); Pro Drive dogfood
- **PRISM:** HOLD — sprint day only after #1 and #2 exit
- **Initiative:** [`initiatives/self-service-travel/`](../initiatives/self-service-travel/)

### D. MSP Meeting Minutes Agent (**live · change-controlled**)

- **Intent:** SharePoint-triggered Azure + Power Automate pipeline: agenda/pack/audio → draft Word minutes for Chairman review
- **Clients/styles:** qed, avca, swc, wakam, rgg
- **Status:** Stable v1.0; production flow documented
- **Action:** **Cannot be updated without James Stock input** — treat as change-controlled / freeze until explicit approval
- **Initiative:** [`initiatives/msp-meeting-minutes/`](../initiatives/msp-meeting-minutes/)

### E. SharePoint Standardiser (**core · Estate Control spine**)

- **Intent:** Audit SharePoint/Teams estates against declarative designs (`prodrive-dual-site`, `principia-project-hub`); Phase 0 measure/compare; provisioning later
- **Why core:** Makes Archiver / SPAT / Inforcer one Align story under Pro Drive 360; strongest joint bet on goals A + B
- **Engineering:** https://github.com/ProDriveIT/prodrive-agent-ops/tree/main/products/sharepoint-standardiser
- **Initiative:** [`initiatives/sharepoint-standardiser/`](../initiatives/sharepoint-standardiser/)

### F–H. Other Estate Control + killed

- **SPAT** — snapshot “who can open this?” for client IT Contacts; Pixel live  
- **CE Mobile Status** — phone readiness gate; Automation Account schedules  
- **SharePoint Archiver** — non-synced Archive library pattern (OneDrive 300k)  
- **Inforcer Alignment Portal** — browsable baseline alignment (Azure SWA; Entra-locked to Pro Drive)  
- **~~PD Performance Hub~~** — **Killed** 2026-09-19; replaced by EOS ([archive summary](../initiatives/archive/pd-performance-hub-summary.md))

---

## 7. Engineering & knowledge map

| Repo | Role |
|------|------|
| [ProDriveIT/GitHub-Repos](https://github.com/ProDriveIT/GitHub-Repos) | Active projects (`10 Projects/`) — KPI automation, agent ecosystem, integrations |
| [ProDriveIT/Github-SupportingData](https://github.com/ProDriveIT/Github-SupportingData) | Business knowledge vault; EOS in Practice (`50-eos`); client packs; PDKB |
| [Pro-Drive-IT-Limited/ProDrive-EOS](https://github.com/Pro-Drive-IT-Limited/ProDrive-EOS) | EOS product engineering (CEOS-based) |
| [ProDriveIT/prodrive-agent-ops](https://github.com/ProDriveIT/prodrive-agent-ops) | Multi-tenant app-only Agent Ops + product folders (Travel is separate Entra app) |
| [ProDriveIT/msp-meeting-minutes-agent](https://github.com/ProDriveIT/msp-meeting-minutes-agent) | Meeting minutes product |
| [ProDriveIT/inforcer-alignment-portal](https://github.com/ProDriveIT/inforcer-alignment-portal) | Alignment portal site |
| [ProDriveIT/pd-performance-hub](https://github.com/ProDriveIT/pd-performance-hub) | **Killed** — historical only; replaced by EOS |
| [ProDriveIT/Pro-Drive-Public](https://github.com/ProDriveIT/Pro-Drive-Public) | Public service desk docs / runbooks |
| [ProDriveIT/cursor-for-product-managers](https://github.com/ProDriveIT/cursor-for-product-managers) | This PM toolkit |
| [ProDriveIT/CIPP](https://github.com/ProDriveIT/CIPP) / [CIPP-API](https://github.com/ProDriveIT/CIPP-API) | M365 multitenant management forks |
| [ProDriveIT/second-brain-skills](https://github.com/ProDriveIT/second-brain-skills) | Claude second-brain skills |

**Company OS agent roster** (under EOS — not separate initiatives):

| Agent | Job | Primary home |
|-------|-----|--------------|
| EOS Facilitator | Traction / L10 / Issues / Rocks | ProDrive-EOS |
| EHAN Agent | Autotask-derived KPIs (evolves from KPI Analysis Assistant) | GitHub-Repos agent-ecosystem + KPI spine |
| Reporting Agent | Draft monthly client HTML from packs | GitHub-Repos → Client Monthly Report initiative |

---

## 8. Strategy & OKRs (pointers)

- **Product map (A/B/C goals):** [`product-vision-and-strategy/product-map.md`](./product-vision-and-strategy/product-map.md)
- Work order + SST strategy: [`product-vision-and-strategy/`](./product-vision-and-strategy/)
- Proposed V/TO seed: Supporting Data `50-eos/vision/` (not yet Agreed)
- OKRs: [`okrs/`](./okrs/)
- Team / R&R: [`team-structure/`](./team-structure/) — Acc Chart draft in §2; historical org codes BP, MT, JS, DB, CR, DS (were in Performance Hub; still useful as people shorthand)

Until those folders have agreed docs, treat this file + the product map as the primary company context.

---

## 9. Access notes for Cloud Agents

| Identity / tool | What it can see |
|-----------------|-----------------|
| `gh` as ProDriveIT integration | Often **public-only** / org list 404 — do not trust `gh` alone for private inventory |
| GitHub MCP | **Can** read private ProDriveIT repos + `Pro-Drive-IT-Limited/ProDrive-EOS` |
| Live Hub / Azure | Needs Pro Drive admin machine / named identity — not inventable from GitHub |

Do **not** invent live Scorecard/Rock values from GitHub `data/` — fictional/pilot seed. Live Hub: Management Team SharePoint.

Snapshot: [`team-structure/github-access-snapshot.md`](./team-structure/github-access-snapshot.md)

---

## 10. Open questions / actions

1. Focus Day with Rob is **1 Oct 2026** (no dashboard). 17 Sep material in Supporting Data is Integrator talking points, not the live date.
2. **MSP Meeting Minutes change control** — James to define who may propose changes and how freeze is lifted (**explicit owner action**).
3. **Product map decisions** — Approve Estate Control family name; confirm Standardiser as spine; whether Estate Control gets capacity after #1 or only via PS delivery ([product-map.md](./product-vision-and-strategy/product-map.md) §8).
4. Inventory of automated vs manual KPIs in the spreadsheet Scorecard path.
5. L10 #2 Mon 29 Sep (Q3 content); L10 #3 Mon 6 Oct (agreed Q4 Rocks). Product sign-off after #3.
6. Client reporting commercially: separate product vs export of same data spine — still open.
7. Will Rob facilitate from the CEOS dashboard after Focus Day / Vision Building?
8. Promote missing live product clients (Pixel, Brunner, David Shepherd, CSC) into `35-clients/` packs where durable truth is needed.
9. Define which Autotask categories count toward Estate Control RTEM impact.
10. Influential contact leaver process is **Proposed** until Autotask flags exist. SOP `70-Triage-leaver-form` stays unchanged until then.

---

## 11. Named people (quick reference)

| Person | Role |
|--------|------|
| Bruce Penson | Visionary / MD; Sales & Marketing; vCIO (Quest pilot) |
| James Stock | Integrator; Head of Operations; Hub operator; product owner for most internal tools |
| Matt Taylor | Finance / Admin + Tech Success (LT) |
| Danny Bray | Technology Success / TAM (Quest pilot) |
| Chris Ross-Lewin | Sales & Marketing (team sheet CR) |
| Dan Sheather | Professional Services (team sheet DS) |
| Rob Liddiard | EOS implementer — Mission Group |
| Claire Kett / Philippa Keith | MSP Secretaries travel contacts |
| Jamie Hanna / John Tytherleigh | Pixel Global SPAT users |
