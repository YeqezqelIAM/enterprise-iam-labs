# Build verification — 2026-12-29

Executed using 3.12.16 Python in the creation environment.

- 10 independent lab suites passed.
- 50 unittest methods passed (including 45 fixture case comparisons via subtests) and 10 command-line output checks passed.
- No PowerShell runtime available; native companion and optional Graph scripts were NOT executed. CI file provided but has not run on GitHub.
- No vendor tenants, production accounts, network calls or identity changes were tested.

## Recorded output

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
