# Proposed architecture

```mermaid
flowchart LR
    N0["User inventory"]
    N1["Approved policy"]
    N2["PowerShell or Python"]
    N3["Exceptions"]
    N4["Owner review"]
    N0 --> N1 --> N2 --> N3 --> N4
```

The supplied script runs entirely on synthetic local inputs. Vendors and approvers are separate trust boundaries. Actual configuration results are not verified.
