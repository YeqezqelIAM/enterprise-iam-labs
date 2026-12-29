# Proposed architecture

```mermaid
flowchart LR
    N0["Isolated AD lab"]
    N1["Anchor and UPN map"]
    N2["Sync preview"]
    N3["Exception review"]
    N4["Entra lab"]
    N0 --> N1 --> N2 --> N3 --> N4
```

The supplied script runs entirely on synthetic local inputs. Vendors and approvers are separate trust boundaries. Actual configuration results are not verified.
