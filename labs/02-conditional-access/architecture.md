# Proposed architecture

```mermaid
flowchart LR
    N0["Test sign-in"]
    N1["Risk and device signals"]
    N2["Decision engine"]
    N3["Report-only evaluation"]
    N4["Evidence"]
    N0 --> N1 --> N2 --> N3 --> N4
```

The supplied script runs entirely on synthetic local inputs. Vendors and approvers are separate trust boundaries. Actual configuration results are not verified.
