# CyberArk PAM Control Assessment

**Status:** Offline simulation using synthetic data. Actual vendor implementation not verified.

## Business problem

Unmanaged privileged accounts, excessive Safe access and stale credentials create risk.

## Objective

Flag invented inventory risks and propose a licensed CyberArk sandbox validation.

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

1. Use an authorized CyberArk training environment and confirm the platform/version.
2. Design one test Safe, owner, access roles and rotation policy; separate administration and audit.
3. Run the synthetic assessment; investigate flags.
4. Manually validate an approved disposable privileged account using supported onboarding and rotation workflow; do not retrieve or publish actual secrets.
5. Verify revocation of temporary tester access and record redacted outcomes.

## Security controls

No secret values; independent Safe owner; least privilege; review rotation exceptions.

## Testing and evidence

Use the [evidence worksheet](evidence.md) for your own test. Offline tests demonstrate sample logic only. Do not claim real environment results without actual observation.

## Limitations

Thirty-day sample threshold is illustrative, not a universal vendor requirement. No CyberArk tenant or API tested.

## Reference starting point

<https://docs.cyberark.com/>
