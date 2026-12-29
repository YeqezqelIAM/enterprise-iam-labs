# Build verification — 2026-12-29

Executed using 3.12.16 Python in the creation environment.

- 10 independent lab suites passed.
- 50 unittest methods passed (including 45 fixture case comparisons via subtests) and 10 command-line output checks passed.
- No PowerShell runtime was available locally during package creation. The native companion scripts were subsequently verified against all ten synthetic fixtures in GitHub Actions. The optional live Graph scripts remain unexecuted.
- No vendor tenants, production accounts, network calls or identity changes were tested.

## GitHub Actions verification

- Workflow: Offline lab verification
- Run ID: 52544840624
- Commit: a72c39d00149ec5b54e918bdf44725cdda77e6e2
- Result: Success (completed)
- Python offline verification step: Success
- PowerShell fixture comparison step: Success

[View verified GitHub Actions run](https://github.com/YeqezqelIAM/enterprise-iam-labs/actions/runs/52544840624)

The workflow tests synthetic inputs only; it does not establish successful configuration of any vendor tenant.

## Recorded local Python output

    PASS 01-jml-automation: 5 tests + CLI
    PASS 02-conditional-access: 5 tests + CLI
    PASS 03-cyberark-pam: 5 tests + CLI
    PASS 04-pim-jit-access: 5 tests + CLI
    PASS 05-sso-federation: 5 tests + CLI
    PASS 06-graph-access-inventory: 5 tests + CLI
    PASS 07-identity-governance: 5 tests + CLI
    PASS 08-hybrid-ad-entra: 5 tests + CLI
    PASS 09-identity-threat-detection: 5 tests + CLI
    PASS 10-iam-compliance-sox: 5 tests + CLI
    10 labs passed
