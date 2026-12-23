# Flow definitions (FR-16 and FR-17)

Standard connectors only: Recurrence, SharePoint, Office 365 Outlook.

Do **not** add Microsoft Entra ID. The connector is Standard, but it asks for directory write consent and is unreliable under MFA Conditional Access. Recipient lists come from `Staff Directory`, which `Provision-PrincipiaRegisters.ps1` syncs from `sg-Principia-Registers-Staff`.

Keep both flows **Off** until Stage 2 / rollout.

FR-16 currently watches `Skills Answers` only. Conflicts stay out until Tom confirms.

Play URL in the email bodies: `https://apps.powerapps.com/play/e/default-4817cf0f-305a-49b9-9457-c74d6d963b44/a/600d8284-3c76-4ef1-8a99-5da7768c3b48`.

Create the flows as `svc-registers@` in the default environment, then turn them off.
