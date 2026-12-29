# Conditional Access & Zero Trust

**Status:** Offline simulation using synthetic data. Actual vendor implementation not verified.

## Business problem

Access decisions should consider session and device signals.

## Objective

Model restrictive session decisions and propose a report-only lab validation.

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

1. Select a disposable app and test security group; confirm a separate emergency account and recovery process.
2. Document example risk, MFA and compliant device requirements.
3. Run the offline examples.
4. With appropriate permissions and licensing, configure test-scoped report-only policies. Check What If and sign-in logs.
5. Compare actual policy evaluations and leave enforcement off until independently approved.

## Security controls

Review missing signals; high risk block in the model; MFA and compliant device required; no broad enforcement.

## Testing and evidence

Use the [evidence worksheet](evidence.md) for your own test. Offline tests demonstrate sample logic only. Do not claim real environment results without actual observation.

## Limitations

Not the actual Entra policy engine. MFA is not necessarily phishing-resistant; risk, device and licensing capabilities vary.

## Reference starting point

<https://learn.microsoft.com/en-us/entra/identity/conditional-access/concept-conditional-access-report-only>
