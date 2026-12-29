# Proposed architecture

```mermaid
flowchart LR
    N0["Entitlement roster"]
    N1["Resource owner"]
    N2["Review decision"]
    N3["Escalation queue"]
    N4["Review evidence"]
    N0 --> N1 --> N2 --> N3 --> N4
```

The supplied script runs entirely on synthetic local inputs. Vendors and approvers are separate trust boundaries. Actual configuration results are not verified.
