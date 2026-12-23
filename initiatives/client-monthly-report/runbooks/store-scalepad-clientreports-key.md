# Store the ScalePad ClientReports key in Azure Key Vault

**Time:** about 20 minutes from here.  
**This pass does:** put a replacement ScalePad key into `kv-pd-platform-reports`, then grant the identities that the monthly job and a future Copilot agent will use.  
**This pass does not:** build the monthly job, connect ScalePad MCP, create the Copilot agent, or change `kv-pd-platform-certs`.

## What you are doing

The vault is already created. Name: **kv-pd-platform-reports**. Resource group: **rg-pd-platform-ops**. Subscription: **Pro Drive Operations**. Region: **UK South**. Permission model: **Azure role-based access control**. Vault URI: `https://kv-pd-platform-reports.vault.azure.net/`

You are putting one replacement ScalePad API key in that vault. Azure Automation will read it later for the unattended monthly run. Copilot Studio will read the same secret later through a secret environment variable. The key itself never goes into GitHub, Cursor chat, Copilot instructions, or a flow’s run history.

You are not storing the key that was pasted into Cursor on 22 Dec 2026. That value is exposed. You will delete it in ScalePad and create a new one.

## Before you start

1. Sign in to Windows as yourself.
2. Open a browser.
3. Have Notepad open. You will paste the new key there once, then clear Notepad at the end.
4. Confirm you can sign in to ScalePad as an Administrator.
5. Confirm you can sign in to Azure as `admin-jstock@prodriveit.co.uk` or `jstock_jit@prodriveit.co.uk`.
6. Do **not** paste the new key into Cursor, Teams, email, or this file.
7. Do **not** open or change **kv-pd-platform-certs**.

## Part A — Delete the exposed ScalePad key

Skip this part only if **ClientReports** from 22 Dec 2026 is already deleted.

1. Go to https://app.scalepad.com
2. Sign in as the ScalePad Administrator who created **ClientReports**.
3. Open your personal API keys page. In ScalePad this is the API keys page for your user.
4. Find the row named **ClientReports**.
5. Delete that key.
6. Confirm the deletion if ScalePad asks.
7. Check that **ClientReports** is no longer in the list.
8. If you cannot find the API keys page, stop. Do not create a second key until the old one is deleted.

## Part B — Create the replacement key

Skip this part only if you already have a replacement key in Notepad that was never pasted into chat.

1. Stay on the ScalePad API keys page.
2. Click **New API key**.
3. In the name box, type `ClientReports`.
4. Set the expiry date to **22 December 2028**, or the latest date ScalePad allows.
5. Click **Generate**.
6. Copy the secret key.
7. Paste it into Notepad.
8. Leave Notepad open.
9. Do **not** paste the key anywhere else.

## Part C — Open the vault that already exists

1. Go to https://portal.azure.com
2. Sign in with the Azure admin account you use for Pro Drive Operations.
3. In the top search box, type `kv-pd-platform-reports`.
4. Click **kv-pd-platform-reports**.
5. Check that **Resource group** is **rg-pd-platform-ops**.
6. Check that **Subscription** is **Pro Drive Operations**.
7. Click **Access configuration** if that item is in the left menu. If it is not, click **Properties**.
8. Check that the permission model is **Azure role-based access control**.
9. If purge protection is off, click **Properties**.
10. If **Enable purge protection** is shown, click it.
11. Confirm purge protection if Azure asks.
12. If purge protection is already on, leave it.

## Part D — Give the signed-in account permission to add the secret

`jstock_jit@prodriveit.co.uk` already has **Key Vault Secrets Officer**. `admin-jstock@prodriveit.co.uk` can manage the vault resource and still cannot add a secret until a data-plane role is assigned.

1. Stay in **kv-pd-platform-reports**.
2. Click **Secrets** on the left.
3. If **+ Generate/Import** is available, skip to Part E.
4. If **+ Generate/Import** is greyed out, click **Access control (IAM)**.
5. Click **+ Add**.
6. Click **Add role assignment**.
7. In the role search box, type `Key Vault Secrets Officer`.
8. Click **Key Vault Secrets Officer**.
9. Click **Next**.
10. Click **+ Select members**.
11. Search for the account you used to sign in to the portal.
12. Click that account.
13. Click **Select**.
14. Click **Review + assign**.
15. Click **Review + assign** again.
16. Wait one minute.
17. Click **Secrets**.
18. Refresh the page.
19. Check that **+ Generate/Import** is available.
20. If it is still greyed out, wait two more minutes and refresh again.

## Part E — Store the replacement key as a secret

1. Stay on **Secrets** in **kv-pd-platform-reports**.
2. Click **+ Generate/Import**.
3. Leave **Upload options** as **Manual**.
4. In **Name**, type `ScalePad-ClientReports-ApiKey`.
5. In **Secret value**, paste the key from Notepad.
6. Leave **Content type** empty.
7. Leave **Set activation date** off.
8. Turn **Set expiration date** on.
9. Set the expiry to **22 December 2028**.
10. Leave **Enabled** as **Yes**.
11. Click **Create**.
12. Click the secret name **ScalePad-ClientReports-ApiKey**.
13. Check that the current version shows as enabled.
14. Do **not** click **Show secret value** unless you need to confirm the paste worked.
15. If you do show the value, close that blade immediately afterwards.

## Part F — Let Azure Automation read the secret

1. Stay in **kv-pd-platform-reports**.
2. Click **Access control (IAM)**.
3. Click **+ Add**.
4. Click **Add role assignment**.
5. Search for `Key Vault Secrets User`.
6. Click **Key Vault Secrets User**.
7. Click **Next**.
8. Set **Assign access to** to **Managed identity**.
9. Click **+ Select members**.
10. Set **Subscription** to **Pro Drive Operations**.
11. Set **Managed identity** to **Automation Account** if that filter exists. If it does not, leave the default and search by name.
12. Search for `aa-kpi-automation-prod`.
13. Click **aa-kpi-automation-prod**.
14. Click **Select**.
15. Click **Review + assign**.
16. Click **Review + assign** again.
17. Check that **aa-kpi-automation-prod** now appears with **Key Vault Secrets User**.

## Part G — Prepare access for a future Copilot agent

Do this now so the later Copilot build does not need the raw key.

1. In the Azure portal top search box, type `Subscriptions`.
2. Click **Subscriptions**.
3. Click **Pro Drive Operations**.
4. Click **Resource providers**.
5. In the filter box, type `Microsoft.PowerPlatform`.
6. Click **Microsoft.PowerPlatform**.
7. Click **Register**.
8. Wait until the status is **Registered**.
9. Go back to **kv-pd-platform-reports**.
10. Click **Access control (IAM)**.
11. Click **+ Add**.
12. Click **Add role assignment**.
13. Select **Key Vault Secrets User**.
14. Click **Next**.
15. Leave **Assign access to** as **User, group, or service principal**.
16. Click **+ Select members**.
17. Search for `Dataverse`.
18. Select **Dataverse** with Object ID `05d6ba5b-f3f6-41a1-a107-0d22ef99f27b`.
19. Do **not** select **Dataverse Resource Provider**.
20. Click **Select**.
21. If **Dataverse Resource Provider** is already in the members list, click the bin icon on that row.
22. Click **Review + assign**.
23. Click **Review + assign** again.
24. Click **+ Add**.
25. Click **Add role assignment**.
26. Select **Key Vault Secrets User**.
27. Click **Next**.
28. Click **+ Select members**.
29. Search for `Microsoft Copilot Studio Service`.
30. If that name is missing, clear the search box.
31. Search for `Power Virtual Agents Service`.
32. Click **Power Virtual Agents Service**. In this tenant that is the Copilot Studio service identity. Application ID `9d8f559b-5984-46a4-902a-ad4271e83efa`.
33. Do **not** pick **Copilot Cowork**.
34. Do **not** pick **Microsoft Copilot Studio agent identity blueprint**.
35. Do **not** pick **Power Virtual Agents** without the word **Service**.
36. Click **Select**.
37. Click **Review + assign**.
38. Click **Review + assign** again.
39. Do **not** create the Copilot agent in this pass.
40. Do **not** put the secret value into Copilot Studio.

## Part H — Clear the key from your PC

1. Go back to Notepad.
2. Delete the key text.
3. Close Notepad.
4. Click **Don’t Save** if Notepad asks to save.
5. Empty the clipboard by copying a single space, or close the browser tab that still shows the ScalePad generate screen.

## Part I — Smoke test without showing the key

1. Stay in the Azure portal.
2. Open **kv-pd-platform-reports**.
3. Click **Secrets**.
4. Check that **ScalePad-ClientReports-ApiKey** is listed.
5. Check that its status is **Enabled**.
6. Click **Access control (IAM)**.
7. Click **Role assignments**.
8. Check that **aa-kpi-automation-prod** has **Key Vault Secrets User**.
9. Check that **Dataverse** has **Key Vault Secrets User**.
10. Check that **Power Virtual Agents Service** or **Microsoft Copilot Studio Service** has **Key Vault Secrets User**.
11. Do **not** click **Show secret value** for this check.
12. If the secret or the Automation role is missing, stop. Do not paste the key into Automation or Copilot as a workaround.

## Done means

- ScalePad no longer lists the old **ClientReports** key that was pasted in chat.
- **kv-pd-platform-reports** contains an enabled secret named **ScalePad-ClientReports-ApiKey**.
- **aa-kpi-automation-prod** has **Key Vault Secrets User** on that vault.
- **Dataverse** has **Key Vault Secrets User** on that vault.
- **Power Virtual Agents Service** (or **Microsoft Copilot Studio Service**, if that name appears) has **Key Vault Secrets User**.
- **kv-pd-platform-certs** is unchanged.
- The raw key is not in Notepad, chat, GitHub, or this file.

## Later (not this job)

- Point the monthly Azure job at vault `kv-pd-platform-reports` and secret `ScalePad-ClientReports-ApiKey`. Do not copy the key into an Automation variable as well.
- When the Copilot agent exists, create a Power Platform secret environment variable that references this vault and secret. Then add the Copilot tag that the test pane asks for (`AllowedAgents` or `AllowedEnvironments`).
- The Copilot agent must call a flow that reads the secret. The agent must never print the secret in a message.
- Run one read-only ScalePad clients call from the Automation identity after the job is wired.
