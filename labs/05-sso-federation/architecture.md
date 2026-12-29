# Proposed architecture

```mermaid
flowchart LR
    N0["App owner"]
    N1["Federation metadata"]
    N2["Configuration validation"]
    N3["Test group"]
    N4["Sign-in evidence"]
    N0 --> N1 --> N2 --> N3 --> N4
```

The supplied script runs entirely on synthetic local inputs. Vendors and approvers are separate trust boundaries. Actual configuration results are not verified.
