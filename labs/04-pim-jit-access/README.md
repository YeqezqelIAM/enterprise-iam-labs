# Privileged Identity Management & JIT Access

**Status:** Offline simulation using synthetic data. Actual vendor implementation not verified.

## Business problem

Standing administrator privileges increase exposure.

## Objective

Review eligible activation requests for approval, MFA, justification and limited duration.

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

1. Choose a low-impact lab directory role and scope.
2. In a licensed Entra lab, document activation requirements, maximum duration and approval roles; maintain independent recovery.
3. Evaluate synthetic requests.
4. With approval, activate a test eligible role and observe actual privileges and expiry.
5. Remove test eligibility and retain redacted audit evidence.

## Security controls

Eligibility is not activation; independent approval; MFA; time-bounded role; no real role changes in code.

## Testing and evidence

Use the [evidence worksheet](evidence.md) for your own test. Offline tests demonstrate sample logic only. Do not claim real environment results without actual observation.

## Limitations

Two-hour limit is a sample policy, not a platform default. No role is assigned or activated here.

## Reference starting point

<https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-configure>
