# IAM Compliance & Segregation of Duties

**Status:** Offline simulation using synthetic data. Actual vendor implementation not verified.

## Business problem

Conflicting permissions or missing approvals can undermine access control evidence.

## Objective

Find illustrative incompatible roles and missing evidence for independent review.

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

1. Define approved conflict rules with process owners in a real audit; use invented rules in this lab.
2. Prepare synthetic users and access roles, approval references and review status.
3. Run offline model and reconcile exception counts with all input records.
4. Design a sample evidence pack with population, approval, reviewer and exception resolution.
5. Escalate proposed actions to owners; document limitations and independent verification.

## Security controls

Access population reconciliation; evidence integrity; independent reviewer; approval is not resolution of an SoD conflict.

## Testing and evidence

Use the [evidence worksheet](evidence.md) for your own test. Offline tests demonstrate sample logic only. Do not claim real environment results without actual observation.

## Limitations

Training example, not SOX legal advice, an audit conclusion or complete control framework.

## Reference starting point

<https://learn.microsoft.com/en-us/entra/id-governance/access-reviews-overview>
