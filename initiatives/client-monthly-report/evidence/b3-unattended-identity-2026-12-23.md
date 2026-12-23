# B3 unattended identity test

**Date:** 23 Dec 2026  
**Assumption:** B3  
**Job:** `22ec920c-a549-4b2b-8ecf-4d10d1630555` on `aa-kpi-automation-prod`  
**Runbook:** `Test-ScalePadClientReportsIdentity` (PowerShell 7.2)  
**Secret handling:** Key read by the Automation managed identity. Key not written to this file, job output, or chat.

## Result

**Pass for the identity read and the ScalePad clients call.** Azure Automation connected as `ManagedService`, read `ScalePad-ClientReports-ApiKey` from `kv-pd-platform-reports`, and received HTTP 200 from `GET https://api.scalepad.com/core/v1/clients`. Quest Fund Placement Ltd was in that list.

This is not yet a monthly `facts.json` run. Revoking the live key was not tested.

## Job

| Field | Value |
|-------|--------|
| Status | Completed |
| Start | 2026-12-23T15:12:46Z |
| End | 2026-12-23T15:12:54Z |
| Exception | none |
| Identity | managed identity (`ManagedService`) |
| Vault | `kv-pd-platform-reports` |
| Secret name | `ScalePad-ClientReports-ApiKey` |
| Vault read | ok |
| Secret length | 71 |
| ScalePad HTTP | 200 |
| Client count | 30 |
| Quest found | true |
| Quest name | Quest Fund Placement Ltd |
| Quest id | `f02d4fb8-e4ce-4b9b-86d1-bebe356ee16e` |

Job output streams contained those fields only. They did not contain the key, an `x-api-key` header, or a Key Vault secret object.

## Revoke test (task 3.4)

**Deferred.** There is no non-prod ScalePad key or vault. Disabling the live `ClientReports` key would stop the next unattended run. Re-run the same job after a spare key exists, or after James agrees a short live disable window.

## What this does not prove

- A closed-month `facts.json` written by Azure with no named login
- HTML landing in Ready for review from Azure alone
- Copilot Studio reading the same secret
- Huntress, Mimecast, Inforcer, or storage figures
