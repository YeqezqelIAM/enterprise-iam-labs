# Proposed architecture

```mermaid
flowchart LR
    N0["Role request"]
    N1["Eligibility"]
    N2["Approval and MFA"]
    N3["Time bound activation"]
    N4["Audit and expiry"]
    N0 --> N1 --> N2 --> N3 --> N4
```

The supplied script runs entirely on synthetic local inputs. Vendors and approvers are separate trust boundaries. Actual configuration results are not verified.
