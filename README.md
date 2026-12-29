# Enterprise IAM Engineering Labs

**Portfolio owner:** Yeqezqel Yisrael (YeqezqelIAM)

Ten standalone, offline IAM control simulations and proposed vendor implementation guides. All inputs are synthetic. Python 3.10+ standard library; PowerShell 7 companion scripts verified against the synthetic fixtures in GitHub Actions. No vendor deployment or access changes occurred.

| Project | Objective |
|---|---|
| [Joiner–Mover–Leaver Automation](labs/01-jml-automation/) | Calculate proposed entitlements and disable flags from synthetic HR events; never make directory changes. |
| [Conditional Access & Zero Trust](labs/02-conditional-access/) | Model restrictive session decisions and propose a report-only lab validation. |
| [CyberArk PAM Control Assessment](labs/03-cyberark-pam/) | Flag invented inventory risks and propose a licensed CyberArk sandbox validation. |
| [Privileged Identity Management & JIT Access](labs/04-pim-jit-access/) | Review eligible activation requests for approval, MFA, justification and limited duration. |
| [SSO & Enterprise Application Federation](labs/05-sso-federation/) | Review synthetic SAML/OIDC inventory configuration; separately validate a permitted application. |
| [PowerShell IAM Access & License Inventory](labs/06-graph-access-inventory/) | Compare synthetic user license data to approved department and status mappings. |
| [Identity Governance & Access Reviews](labs/07-identity-governance/) | Create a synthetic access review queue and propose escalations and removal. |
| [Hybrid AD & Entra ID Reconciliation](labs/08-hybrid-ad-entra/) | Identify synthetic directory-to-cloud matching exceptions before separately configuring a test sync. |
| [Identity Threat Detection & Sign-In Triage](labs/09-identity-threat-detection/) | Prioritize synthetic sign-in cases using simple, transparent thresholds. |
| [IAM Compliance & Segregation of Duties](labs/10-iam-compliance-sox/) | Find illustrative incompatible roles and missing evidence for independent review. |

## Reproduce all offline tests

    python3 tools/run_all.py

Each lab includes architecture, sample and expected JSON, native PowerShell, Python, unit tests, worksheet for documenting future live lab evidence, proposed implementation and security limitations. See [build verification](BUILD-VERIFICATION.md). The GitHub Actions Python test suite and PowerShell fixture-comparison step both completed successfully.

Lab only. Review licensing and platform documentation, use approval and least privilege, and never publish actual tenant identifiers or authentication details. Optional Graph reader scripts require a known authorized sandbox and delegated read scopes. The main scripts have no network or write authority.
