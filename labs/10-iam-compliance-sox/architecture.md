# Proposed architecture

```mermaid
flowchart LR
    N0["Role matrix"]
    N1["Access population"]
    N2["SoD assessment"]
    N3["Exception owners"]
    N4["Evidence binder"]
    N0 --> N1 --> N2 --> N3 --> N4
```

The supplied script runs entirely on synthetic local inputs. Vendors and approvers are separate trust boundaries. Actual configuration results are not verified.
