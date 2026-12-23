# Sign Maker in as svc-registers

**Time:** about 5 minutes.  
**This pass:** sign Power Apps Maker in as the licensed service account.  
**Out of scope:** switching `pac`, creating a new Entra app, sharing the canvas app with Staff, turning flows on.

## What you are doing

The canvas app and the two email flows must be owned by `svc-registers@`. JIT has no Power Apps licence. Cursor will not type the password.

A Maker tab is open for `svc-registers@principia-advisory.com`. After a timeout, restart from the account picker and choose that account, not JIT.

## Before you start

1. Open Bitwarden.
2. Find the `svc-registers@` password you stored on 22 Dec 2026.
3. Have the MFA device for that account ready.

## Part A — Complete the Maker sign-in

1. Switch to the Cursor browser tab titled **Sign in to your account** or **Approve sign in request**.
2. If the prompt says **Enter the password for svc-registers@principia-advisory.com**, paste the Bitwarden password and click **Sign in**.
3. If the prompt is for any other account, stop and tell Cursor.
4. If Microsoft shows **Approve sign in request**, open Authenticator and approve the number shown on the page.
5. If Microsoft asks whether to stay signed in, click **Yes**.
6. Wait until Power Apps Maker loads.
7. Confirm the environment name includes **Principia Advisory SARL (default)**.
8. If Maker opens **Lisa Young** or any other environment, stop and tell Cursor.
9. Reply in this chat: `signed in`.

## Done means

- Maker is signed in as `svc-registers@`.
- The default environment is selected.
- `pac` is still on Pro Drive.
- `m365` is still on `principia`.

## Later (not this job)

- Build the canvas app and the two OFF flows.
- Share the app with Reviewers only.
- Turn the flows on at rollout.
