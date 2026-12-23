# Grant Power Platform consent for ProDrive-Ops-CLI

**Status 22 Dec 2026: Parts A–C complete.** Consent verified. `m365 pp environment list --asAdmin` returned Principia environments. Default environment protection level is Basic.

**Time:** about 15 minutes.  
**This pass:** add two delegated APIs on the existing Pro Drive app, then grant admin consent in Principia.  
**Out of scope:** switching `pac`, creating a new Entra app, Dataverse, canvas app build, Conditional Access, and consenting other client tenants.

## What you are doing

`ProDrive-Ops-CLI` currently requests Microsoft Graph only. Principia has granted Graph only. That is why `m365 pp environment list` still returns `AADSTS65001`.

You add delegated **PowerApps Service** and **Azure Resource Manager** on the home app in Pro Drive. Then you grant admin consent for those permissions in Principia as `JStock_jit@`.

The CLI still acts as the signed-in user. You are not adding application permissions. You are not creating a second app.

## Before you start

1. Keep this file open beside you.
2. Use a private browser window if your normal window is already signed into the wrong tenant.
3. Have `admin-jstock@prodriveit.co.uk` ready for Pro Drive.
4. Have `JStock_jit@principia-advisory.com` ready for Principia.
5. Do **not** sign in as `svc-registers@` for this pass.
6. Do **not** switch the `pac` login.

## Part A — Add the two APIs on the Pro Drive app

1. Open https://entra.microsoft.com
2. Check the signed-in account in the top right.
3. If the account is not `admin-jstock@prodriveit.co.uk`, sign out.
4. Sign in as `admin-jstock@prodriveit.co.uk`.
5. Click the settings gear, or the directory name, if the portal is not showing the Pro Drive tenant.
6. Switch to the **Pro Drive** directory if it is not already selected.
7. Click **Identity**.
8. Click **Applications**.
9. Click **App registrations**.
10. Click **All applications**.
11. In the search box, type `ProDrive-Ops-CLI`.
12. Click **ProDrive-Ops-CLI**.
13. Confirm the Application (client) ID is `057fb66e-aae7-4b1d-93bb-cc98e2f948e2`.
14. If the ID is different, stop. Do not edit a different app.
15. Click **API permissions**.
16. Look at the configured permissions list.
17. Confirm **Microsoft Graph** is already listed.
18. If **PowerApps Service** is already listed with **User**, skip to step 28.
19. Click **Add a permission**.
20. Click **APIs my organization uses**.
21. In the search box, type `475226c6-020e-4fb2-8a90-7a972cbfc1d4`.
22. Click **PowerApps Service**.
23. Click **Delegated permissions**.
24. Tick **User**.
25. Confirm the permission text is **Access the PowerApps Service API**.
26. Click **Add permissions**.
27. If **Azure Resource Manager** or **Azure Service Management** is already listed with **user_impersonation**, skip to step 37.
28. Click **Add a permission**.
29. Click **APIs my organization uses**.
30. In the search box, type `797f4846-ba00-4fd7-ba43-dac1f8f63013`.
31. Click **Azure Resource Manager**. If that name is missing, search for `Azure Service Management` and pick the entry with that same ID.
32. Click **Delegated permissions**.
33. Tick **user_impersonation**.
34. Confirm the permission text is **Access Azure Resource Manager as organization users**, or **Access Azure Service Management as organization users**.
35. Click **Add permissions**.
36. Do **not** add application permissions.
37. Do **not** add Dataverse, Microsoft Flow Service, or Power Platform API in this pass.
38. Do **not** click **Grant admin consent for Pro Drive** unless you also want the Pro Drive CLI itself to call Power Platform. Principia still needs its own consent in Part B.
39. Leave this browser tab open.

## Part B — Grant admin consent in Principia

1. Open a new private window, or a second browser profile.
2. Open https://entra.microsoft.com
3. Sign in as `JStock_jit@principia-advisory.com`.
4. Confirm the directory is **Principia Advisory**.
5. If the directory is Pro Drive, switch to **Principia Advisory**.
6. Click **Identity**.
7. Click **Applications**.
8. Click **Enterprise applications**.
9. Click **All applications**.
10. In the search box, type `ProDrive-Ops-CLI`.
11. Click **ProDrive-Ops-CLI**.
12. Confirm the Application ID is `057fb66e-aae7-4b1d-93bb-cc98e2f948e2`.
13. If the ID is different, stop.
14. Click **Permissions**.
15. Click **Admin consent**.
16. If the portal says **Grant admin consent for Principia Advisory**, click that.
17. Review the consent screen.
18. Confirm the app name is **ProDrive-Ops-CLI**.
19. Confirm the permissions include **Access the PowerApps Service API**.
20. Confirm the permissions include the Azure Resource Manager / Azure Service Management user impersonation permission.
21. If the PowerApps or Azure permission is missing from the consent screen, stop. Part A did not save.
22. Click **Accept**.
23. Wait until the permissions list refreshes.
24. Confirm **PowerApps Service** shows as granted for Principia Advisory.
25. Confirm the Azure Resource Manager / Azure Service Management permission shows as granted for Principia Advisory.
26. Do **not** grant consent to any other enterprise application.
27. Do **not** change Conditional Access.
28. Do **not** add `svc-registers@` to any admin role.

If the Grant button is missing, or Accept fails, stop and send a screenshot. Do not create a new app.

## Part C — Tell Cursor it is done

1. Reply in this chat: `consent done`.
2. Leave `m365` on the `principia` connection.
3. Leave `pac` signed in as Pro Drive.

Cursor will then re-run the Power Platform environment list against Principia. If the existing CLI token is stale, Cursor will ask you to refresh the named `principia` connection. Do not re-enrol unless that refresh fails.

## Done means

- ProDrive-Ops-CLI in Pro Drive lists **PowerApps Service / User** and **Azure Resource Manager / user_impersonation**.
- Principia enterprise app **ProDrive-Ops-CLI** shows those permissions as granted.
- No new Entra app exists.
- `pac` is still on Pro Drive.

## Later (not this job)

- Switch `pac` to Principia, after you say so.
- Check that Principia's default environment is not a Managed Environment.
- Register `ProDrive-Ops-CLI` as a Power Platform management app, only if the environment list still fails after consent.
- Consent the same two APIs in other client tenants, only when those tenants need Power Platform CLI.
- Build the canvas app and the two email flows.
