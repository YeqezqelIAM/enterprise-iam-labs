# Proposed architecture

```mermaid
flowchart LR
    N0["HR event"]
    N1["Identity match"]
    N2["Entitlement diff"]
    N3["Approval queue"]
    N4["Audit evidence"]
    N0 --> N1 --> N2 --> N3 --> N4
```

The supplied script runs entirely on synthetic local inputs. Vendors and approvers are separate trust boundaries. Actual configuration results are not verified.
