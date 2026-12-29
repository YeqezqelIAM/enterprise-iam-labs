# Hybrid AD & Entra ID Reconciliation

**Status:** Offline simulation using synthetic data. Actual vendor implementation not verified.

## Business problem

Mismatched source anchors and duplicate usernames can cause synchronization issues.

## Objective

Identify synthetic directory-to-cloud matching exceptions before separately configuring a test sync.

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

1. Use isolated VMs, test domain and dedicated test tenant only.
2. Select supported sync approach and confirm prerequisites and source-anchor strategy.
3. Run fictional mapping and investigate duplicate or unmatched records.
4. If authorized, use a supported staging/preview approach with test-only OU scope; verify sync errors.
5. Remove the temporary connector and resources per vendor instructions.

## Security controls

No real syncing; manual duplicate review; staging; do not force-match identity anchors.

## Testing and evidence

Use the [evidence worksheet](evidence.md) for your own test. Offline tests demonstrate sample logic only. Do not claim real environment results without actual observation.

## Limitations

Real UPN differences can be legitimate. Source-of-authority and supported matching policy must be documented before deployment.

## Reference starting point

<https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/whatis-azure-ad-connect>
