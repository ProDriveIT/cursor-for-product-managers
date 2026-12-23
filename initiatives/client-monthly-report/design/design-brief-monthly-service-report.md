# Design brief: monthly service report (Bruce HTML)

**Feature:** monthly-service-report  
**Date:** 2026-12-22  
**Status:** Locked 22 Dec 2026. James accepted the Quest September page. Control file: [monthly-service-report-locked-2026-12-22.html](./monthly-service-report-locked-2026-12-22.html). Sample client and figures stay sample-only.  
**Pair:** [design-brief-monthly-service-report.json](./design-brief-monthly-service-report.json)  
**Spec:** [prd-bruce-monthly-service-report.md](../prd/prd-bruce-monthly-service-report.md)  
**Control file:** [../inputs/monthly_service_report_sample.html](../inputs/monthly_service_report_sample.html)  
**Supersedes for UI:** [design-brief-quest-monthly-report.md](./design-brief-quest-monthly-report.md) if James signs the 22 Dec decision.

## Purpose and audience

One email-safe HTML report a client decision-maker can read in one sitting. Primary reader: the client. Secondary: that client’s vCIO, checking figures before send.

## Tone and brand voice

Brand: Pro Drive Branding 2026. Locale: en-GB. Voice: plain, specific, calm. Client-facing: **your** estate.

**Do**

- Lead with the month’s figures, then a short explanation.
- Keep the sample section order.
- Show SLA and storage as a percent in text, not colour alone.

**Don't**

- Print ticket IDs, end-user names, or another client’s work.
- Copy Hartley & Shaw sample numbers into a live draft.
- Restyle per client.

## Tokens from the sample

| Token | Value | Role |
|-------|-------|------|
| `color.page` | `#000000` | Page background |
| `color.container` | `#111111` | 600px report body |
| `color.border` | `#262626` | Container and footer rule |
| `color.card` | `#1a1a1a` | SLA, storage, improvements, looking-ahead cards |
| `color.card.border` | `#2a2a2a` | Card border |
| `color.accent` | `#B1FF53` | Eyebrow, tiles, bars, links, bullets |
| `color.ink` | `#FFFFFF` | Client name, section titles |
| `color.body` | `#e6e6e6` | Body copy |
| `color.muted` | `#8a8f96` | Month, footer, storage caption |
| `color.tile.ink` | `#000000` | Number on green tile |
| `font.family` | Arial, Helvetica, sans-serif | Sample stack; TikTok Sans if embedded later |
| `layout.width` | 600px | Email container |

## Regions

| Region | Required content |
|--------|------------------|
| Header | Logo, Monthly Service Report, client name, month |
| Executive summary | Short prose grounded in facts |
| Keeping you running | Proactive tickets, service requests, incidents, service level agreement bar, SharePoint storage if present. Tiles in this row are equal size. |
| Moving you forward | Jobs and projects, alignment jobs, improvements made. Tiles in this row are equal size. |
| Keeping you safe | Cyber incidents, risky staff count, shadow AI apps, each omitted if unavailable |
| Improvements across our client base | Delivered and planned |
| Looking ahead | Next alignment audit, next strategic planning meeting, omitted if no date. Boxes in this row are equal size. |
| Footer | That client’s virtual chief information officer name and email, Pro Drive phone, site |

Client-page copy uses full wording. Do not print SLA, vCIO, or IT.

## Success

- vCIO first glance: black, green, logo, sample section order.
- Zero sample figures on a live draft.
- A redesign of chrome is a fail unless Bruce asks for it.
