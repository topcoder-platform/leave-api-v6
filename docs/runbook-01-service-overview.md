# leave-api-v6 — Service overview

Records staff and contractor leave dates and holidays. Scheduled notifications use identity lookups and the Bus API independently of interactive calendar requests.

CircleCI promotes an image digest to ECS. The production manifest identifies the service, task family and container-to-image mapping.

Reviewed against [`develop@177095d1`](https://github.com/topcoder-platform/leave-api-v6/tree/177095d11ef105eab8a211e8d71ee1f552b90466) and [`master@5430137e`](https://github.com/topcoder-platform/leave-api-v6/tree/5430137ecd962ad5023587e5128809f5d3b1ea96) on 10 December 2026. The release job identifies the artifact deployed for a particular run.

## Runbook

- [Architecture diagram](runbook-02-architecture.md)
- [Service flow](runbook-03-service-flow.md)
- [Data flow and classification](runbook-04-data-classification.md)
- [API and Swagger reference](runbook-05-api-reference.md)
- [Authentication and authorization](runbook-06-authentication-authorization.md)
- [Secrets and certificate management](runbook-07-secrets-certificates.md)
- [Logging and monitoring](runbook-08-logging-monitoring.md)
- [L1 troubleshooting guide](runbook-09-l1-troubleshooting.md)
- [Deployment and rollback](runbook-10-deployment-rollback.md)
- [Backup, recovery and disaster recovery](runbook-11-backup-recovery-dr.md)
- [Vulnerability and patch management](runbook-12-vulnerability-patch-management.md)
- [Known risks and security exceptions](runbook-13-risks-exceptions.md)

## References and evidence

- [README.md](../README.md) · [.nvmrc](../.nvmrc)
- [Production workflow](https://github.com/topcoder-platform/leave-api-v6/blob/5430137ecd962ad5023587e5128809f5d3b1ea96/.circleci/config.yml) · [Production target selection](https://github.com/topcoder-platform/leave-api-v6/blob/5430137ecd962ad5023587e5128809f5d3b1ea96/deploy/prod.json) · [Production deployment job](https://app.circleci.com/workflow/d041652e-eff8-4c05-99b7-49029cfb8542/job/10b7eadc-1594-4d38-a892-970a1d687b0e) · [Merged production PR](https://github.com/topcoder-platform/leave-api-v6/pull/38)
