# leave-api-v6 — Data flow and classification

## Personally identifiable information (PII)

**Personnel records.** A leave row associates a staff member’s user ID with dates and leave status. Creator and updater fields can identify another employee. Calendar exports containing those associations are restricted workforce PII. [schema.prisma](../prisma/schema.prisma)

**Notifications.** Identity lookups handle staff names, handles and contact details for reminders and summaries. Limit recipient lists and identifiable absence schedules to the approved workforce audience. [identity.service.ts](../src/integrations/identity.service.ts) · [leave-notifications.service.ts](../src/leave/leave-notifications.service.ts)

## Data in motion

Validate the staff caller and apply the calendar operation. Store the member's leave dates or the authorized holiday change. The scheduler computes the relevant date window for weekday summaries and month-end reminders. It resolves recipients and requests notification delivery separately.

| Boundary | Data or operation | Handling |
| --- | --- | --- |
| Business data | Member identities, absence dates and reminder recipients | Restricted workforce information. |
| Leave and holiday tables | Member-linked absences and organization holidays | Aggregate holidays and individual absence records require different disclosure decisions. |
| Scheduled reminders and summaries | Selected staff recipients, reporting window and leave information | Limit recipient scope to the configured workforce channel. |
| Diagnostic record | Time, operation, status and redacted correlation reference | Internal operational data. Restrict access to any identifier that can be joined back to a person. |
| Authentication boundary | Credentials, tokens and signed capabilities used by this workload | Restricted. Keep values out of URLs shared for support, exports and scan evidence. |

## Persistence and disclosure

LeaveAccessGuard admits human staff and administrators and denies machine callers. Administrative operations have their own guard. Scheduled outbound calls use machine credentials.

Use the classifications above as engineering handling guidance. The data owner supplies the applicable retention period and deletion schedule for each production store and export.

## References and evidence

- [prisma/schema.prisma](../prisma/schema.prisma) · [src/leave/leave.service.ts](../src/leave/leave.service.ts) · [src/leave/leave-notifications.service.ts](../src/leave/leave-notifications.service.ts)
- [Architecture diagram](runbook-02-architecture.md)
- [Backup, recovery and disaster recovery](runbook-11-backup-recovery-dr.md)
