# leave-api-v6 — Secrets and certificate management

The inbound JWT verifier, PostgreSQL login and outbound credentials for role lookup and notifications have separate trust boundaries. Verify the scheduler's machine-token acquisition independently of an interactive staff session.

## Rotation and verification

ECS resolves configured Parameter Store or Secrets Manager references using the execution role at task launch. The task role governs AWS requests made by application code. Review the binding and custodian of each value before rotation. A replacement task resolves launch-time secret bindings. Stage compatible key or CA overlap where the protocol supports it, deploy through the normal workflow, verify the affected dependency and only then retire the old version.

For TLS, identify the termination point for each affected connection. Record the certificate identifier, expiry, issuer or CA version and renewal owner. Validate a fresh handshake after rotation. Keep private keys, parameter values and connection strings in their managed stores.

Attach the approved rotation record, UTC change time and post-change verification to the restricted audit case. The rotation interval and next due date require the custodian’s current record.

## References and evidence

- [deploy/release.py](../deploy/release.py) · [deploy/MIGRATION.md](../deploy/MIGRATION.md)
- [src/auth/guards/leave-access.guard.ts](../src/auth/guards/leave-access.guard.ts)
- [Production target selection](https://github.com/topcoder-platform/leave-api-v6/blob/5430137ecd962ad5023587e5128809f5d3b1ea96/deploy/prod.json)
- [Restricted infrastructure evidence](https://github.com/topcoder-platform/v6-services-iac/blob/dee28e8a34b08f5c049c863f49560f96f01b7ae7/services/leave-api-v6/deploy/prod-baseline.json)
