# Proposed architecture

```mermaid
flowchart LR
    N0["Sign-in summaries"]
    N1["Signal evaluation"]
    N2["Triage queue"]
    N3["Analyst review"]
    N4["Evidence"]
    N0 --> N1 --> N2 --> N3 --> N4
```

The supplied script runs entirely on synthetic local inputs. Vendors and approvers are separate trust boundaries. Actual configuration results are not verified.
