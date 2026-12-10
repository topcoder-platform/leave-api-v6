# leave-api-v6 — Architecture diagram

Records staff and contractor leave dates and holidays. Scheduled notifications use identity lookups and the Bus API independently of interactive calendar requests.

```mermaid
flowchart LR
    inputNode["Leave tracker clients"] -->|"HTTPS"| serviceNode["leave-api-v6 on ECS"]
    serviceNode -->|"store leave and holidays"| dep0["PostgreSQL"]
    serviceNode -->|"resolve role members"| dep1["Identity API"]
    serviceNode -->|"request reminders"| dep2["Bus API"]
```

CircleCI promotes an image digest to ECS. The production manifest identifies the service, task family and container-to-image mapping.

## References and evidence

- [src/leave/leave.service.ts](../src/leave/leave.service.ts) · [src/leave/leave-notifications.service.ts](../src/leave/leave-notifications.service.ts) · [prisma/schema.prisma](../prisma/schema.prisma)
- [Production target selection](https://github.com/topcoder-platform/leave-api-v6/blob/5430137ecd962ad5023587e5128809f5d3b1ea96/deploy/prod.json)
- [Restricted infrastructure evidence](https://github.com/topcoder-platform/v6-services-iac/blob/dee28e8a34b08f5c049c863f49560f96f01b7ae7/services/leave-api-v6/deploy/prod-baseline.json)
