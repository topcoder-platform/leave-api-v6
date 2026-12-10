# leave-api-v6 — Authentication and authorization

## Trust decision

LeaveAccessGuard admits human staff and administrators and denies machine callers. Administrative operations have their own guard. Scheduled outbound calls use machine credentials.

## Verification

For an authorized test identity, compare the requested operation, caller class and target resource with the policy in the linked implementation. Verify an allowed case and the corresponding denial in a controlled environment. Retain the policy revision and outcome. Omit credentials, raw claims and personal identifiers from audit evidence.

## References and evidence

- [src/auth/guards/leave-access.guard.ts](../src/auth/guards/leave-access.guard.ts) · [src/auth/guards/admin-only.guard.ts](../src/auth/guards/admin-only.guard.ts)
- [Data flow and classification](runbook-04-data-classification.md)
