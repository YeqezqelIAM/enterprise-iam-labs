# Identity Threat Detection & Sign-In Triage

**Status:** Offline simulation using synthetic data. Actual vendor implementation not verified.

## Business problem

Repeated failures and suspicious sign-in signals need consistent triage.

## Objective

Prioritize synthetic sign-in cases using simple, transparent thresholds.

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

1. Define synthetic scenarios for ordinary, repeated failures, high risk and unknown signals.
2. Run local triage and review thresholds and false positives.
3. Generate only ordinary test success and failure events in an authorized tenant; correlate timestamps and outcomes.
4. Optionally run the bounded read-only Graph sample against a known test identity.
5. Document disposition and suggested actions; avoid automated account isolation or session revocation.

## Security controls

No attacks against users; do not declare compromise based only on score; bounded query; redaction.

## Testing and evidence

Use the [evidence worksheet](evidence.md) for your own test. Offline tests demonstrate sample logic only. Do not claim real environment results without actual observation.

## Limitations

Illustrative thresholds, not validated detection rules or vendor risk scoring. Records summarize a review window.

## Reference starting point

<https://learn.microsoft.com/powershell/module/microsoft.graph.reports/get-mgauditlogsignin>
