# Proposed architecture

```mermaid
flowchart LR
    N0["Account inventory"]
    N1["Safe ownership"]
    N2["Rotation assessment"]
    N3["Remediation approval"]
    N4["PAM evidence"]
    N0 --> N1 --> N2 --> N3 --> N4
```

The supplied script runs entirely on synthetic local inputs. Vendors and approvers are separate trust boundaries. Actual configuration results are not verified.
