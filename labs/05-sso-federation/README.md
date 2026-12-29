# SSO & Enterprise Application Federation

**Status:** Offline simulation using synthetic data. Actual vendor implementation not verified.

## Business problem

Incorrect federation settings can break authentication or allow unintended access.

## Objective

Review synthetic SAML/OIDC inventory configuration; separately validate a permitted application.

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

1. Choose an approved disposable application and follow its integration instructions.
2. Record issuer, audience, allowed ACS/redirect URLs, signature expectations and assignments.
3. Run the model and investigate missing or invalid values.
4. Configure the test app and confirm expected success plus denied unassigned account.
5. Remove test assignments; never publish keys, tokens or client secrets.

## Security controls

Exact HTTPS callbacks; issuer/audience checks; restricted assignments; expected signatures; no tokens in fixtures.

## Testing and evidence

Use the [evidence worksheet](evidence.md) for your own test. Offline tests demonstrate sample logic only. Do not claim real environment results without actual observation.

## Limitations

Configuration checklist, not cryptographic or protocol validation. Real SAML and OIDC require supported libraries, trust validation, time windows, and protocol-specific safeguards.

## Reference starting point

<https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/what-is-single-sign-on>
