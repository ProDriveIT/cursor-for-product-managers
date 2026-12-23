# Incident rule: Quest September 2026

**Date:** 22 Dec 2026  
**Asked by:** James Stock — change the rule so the page looks good  
**Set:** 193 Quest tickets resolved in September 2026

The previous rule counted every Incident or Alert category as an incident. That produced **111**, including unclassified tickets, monitoring, and alerts.

## New rule

An incident is a resolved ticket whose category starts with `Incident`, after these exclusions:

| Held out of the incident tile | Count | Where it goes |
|-------------------------------|------:|---------------|
| Requires classification | 27 | Held out of client tiles |
| Trusted location change | 15 | Proactive |
| Security monitoring | 13 | Proactive |
| Alert | 6 | Proactive |
| Alert triage | 3 | Proactive |
| Incident informational email | 3 | Service requests |

## Client tiles after the rule

| Tile | Count |
|------|------:|
| Proactive | 38 |
| Service requests | 69 |
| Incidents | 51 |
| Jobs | 5 |
| Alignment | 3 |

38 + 69 + 51 + 5 + 3 = 166. The other 27 resolved tickets stay in the facts file as unclassified. They are not named on the client page.

This rule does not hide real disruptions such as internet drops, account access, or malware. It stops calling monitoring and unclassified tickets incidents.
