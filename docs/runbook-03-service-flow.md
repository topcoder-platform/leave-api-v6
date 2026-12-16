# leave-api-v6 — Service flow

## Processing sequence

1. Validate the staff caller and apply the calendar operation. Store the member's leave dates or the authorized holiday change.
2. The scheduler computes the relevant date window for weekday summaries and month-end reminders. It resolves recipients and requests notification delivery separately.

## Failure at the boundary

A successful calendar read does not confirm delivery. Check the UTC schedule, date window and Bus publication before requesting a repeat reminder.

Use the UTC job window, recipient lookup outcome and notification publication to trace missed reminders. Restrict absence dates and staff addresses in diagnostic exports.

## References and evidence

- [src/leave/leave.service.ts](../src/leave/leave.service.ts) · [src/leave/leave-notifications.service.ts](../src/leave/leave-notifications.service.ts) · [prisma/schema.prisma](../prisma/schema.prisma)
- [L1 troubleshooting guide](runbook-09-l1-troubleshooting.md)
