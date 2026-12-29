# Identity Governance & Access Reviews

**Status:** Offline simulation using synthetic data. Actual vendor implementation not verified.

## Business problem

Access reviews without accountable owners and evidence can leave inappropriate access.

## Objective

Create a synthetic access review queue and propose escalations and removal.

## Architecture

See [proposed workflow diagram](architecture.md).

## Reproduce offline

Requires Python 3.10+ (standard library only). From this lab directory:

    python3 lab.py
    python3 -m unittest -v test_lab.py

Optional native PowerShell 7 implementation (prepared but not run in the build environment):

    pwsh -NoProfile -File ./Invoke-Lab.ps1

The scripts read [sample.json](sample.json) and print results. Compare with [expected.json](expected.json). No external network or vendor access. Synthetic normalized schema is not vendor-native.

## Proposed live lab implementation

1. Select a nonproduction group and accountable owner.
2. Define review population, reviewer independence, timeline and default no-response behavior.
3. Run the synthetic decision queue.
4. Where licensed, create a scoped test access review and record decisions before applying anything.
5. Verify cleanup after approvals and note actual outcomes.

## Security controls

No automatic revocation; missing owner escalated; independent reviewer; evidence and time limits.

## Testing and evidence

Use the [evidence worksheet](evidence.md) for your own test. Offline tests demonstrate sample logic only. Do not claim real environment results without actual observation.

## Limitations

Real remediation requires business approval, dependency checks and evidence. No actual review or removal was performed.

## Reference starting point

<https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview>
