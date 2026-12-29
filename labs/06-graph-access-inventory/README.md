# PowerShell IAM Access & License Inventory

**Status:** Offline simulation using synthetic data. Actual vendor implementation not verified.

## Business problem

Manual inventory and excess license assignment can create waste and governance gaps.

## Objective

Compare synthetic user license data to approved department and status mappings.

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

1. Define approved lab entitlements and sample fields.
2. Review least-privilege Graph read permissions before any connected query.
3. Run offline fixture; examine disabled users with licenses, missing and unexpected licenses.
4. Optionally inspect one known sandbox user with the supplied read-only Graph script after authorization.
5. Reconcile to approved SKU mapping and document review; do not change licenses automatically.

## Security controls

Read-only optional access; unknown departments reviewed; no live exports by default.

## Testing and evidence

Use the [evidence worksheet](evidence.md) for your own test. Offline tests demonstrate sample logic only. Do not claim real environment results without actual observation.

## Limitations

Synthetic SKU labels are not actual Microsoft SKU IDs. Real license reclamation requires documented entitlements and retention checks.

## Reference starting point

<https://learn.microsoft.com/powershell/module/microsoft.graph.users/get-mguser>
