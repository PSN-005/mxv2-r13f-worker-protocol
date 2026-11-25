# Code signing policy — PROPOSED, NOT ACTIVE

No artifact in this candidate is signed by SignPath Foundation. The previously
built R1C18 artifact remains unsigned and blocked by Smart App Control on
Laptop 1. A hash match is not publisher authentication.

Proposed SignPath Foundation process, **subject to approval**:

- Code signing roles: maintainers as authors; reviewed PRs from contributors;
  designated approvers for each release. Proposed author, reviewer and
  per-release signing approver: PSN-005. No additional approvers appointed.
  Roles are not yet activated in SignPath. MFA is required for all
  maintainers and SignPath users.
- Only artifacts originating from reviewed source commits built on a GitHub-
  hosted runner may be considered for future signature requests.
- Signing requests require manual release approval and origin verification.
- Release pages must disclose signing status truthfully.
- The Worker neither collects telemetry nor initiates networking; its only
  protocol is explicitly provided stdin/stdout. (Review this claim against code.)
- Release artifacts must be independently checked; signature trust alone is
  not equivalent to R13D release admission.

Do not publicly claim a certificate until actual Foundation approval.
