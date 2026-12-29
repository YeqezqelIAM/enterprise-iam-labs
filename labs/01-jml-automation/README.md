# Joiner–Mover–Leaver Automation

**Status:** Offline simulation using synthetic data. Actual vendor implementation not verified.

## Business problem

Manual personnel changes can leave stale access or orphan accounts.

## Objective

Calculate proposed entitlements and disable flags from synthetic HR events; never make directory changes.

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

1. Prepare synthetic department mappings and disposable identities.
2. Confirm authoritative employee identifiers in a dedicated test environment.
3. Run the planner; inspect joiner, mover, leaver and unknown department cases.
4. Only with approval, manually reproduce a change on a test identity; compare memberships and audit logs.
5. Remove lab-only access and verify cleanup.

## Security controls

Immutable ID matching; explicit approval; unknown departments require review; treat leavers as disable and remove proposals, not deletion.

## Testing and evidence

Use the [evidence worksheet](evidence.md) for your own test. Offline tests demonstrate sample logic only. Do not claim real environment results without actual observation.

## Limitations

Groups represent only managed entitlements; real workflow must preserve approved exceptions and handle sessions, licenses, privileged roles, retention and dependencies separately.

## Reference starting point

<https://learn.microsoft.com/en-us/entra/id-governance/what-are-lifecycle-workflows>
