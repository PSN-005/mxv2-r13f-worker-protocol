# R1C22 - Proposed signing governance

Status: DRAFT - NOT ACTIVE
Project: MX-V2 R13F Worker Protocol
Repository: PSN-005/mxv2-r13f-worker-protocol
License: Apache-2.0
Scope: isolated Worker only

## Team responsibilities

- Maintainer and authorized author: PSN-005
- Reviewer of contributions from other authors: PSN-005
- Proposed release-signing approver: PSN-005
- Additional reviewers/approvers: none appointed
- No automated signing approval is authorized

These roles are proposed and require confirmation before
activation in SignPath.

## Account security

- GitHub MFA: enabled for PSN-005, verified 2026-11-25
- GitHub recovery codes: must be stored securely
- SignPath MFA and accounts: not yet configured
- Signing credentials must not be stored in source code

## Source and build controls

- Every release must identify an exact Git commit
- Source, project files, and CI workflows must be reviewed
- Signing builds must originate from a trusted build system
- GitHub-hosted Windows CI is the proposed build environment
- SignPath origin verification must be enabled
- Manual approval is required for every signing request
- Release artifacts must have recorded SHA-256 hashes

## Release restrictions

- No signing request until SignPath acceptance and setup
- No public release before publication-security clearance
- No signing of Broker, D2, I05/I06 or protected components
- No assumption that a signature guarantees SAC acceptance
- No assumption that a signature satisfies R13D admission
- No production deployment without separate authorization

## Product metadata

Proposed product name: MX-V2 R13F Worker Protocol
Release version: 0.1.0 PROPOSED; publication approval pending
Binary version attributes: VERIFIED on .NET 10 Windows CI run 45565537177
FileVersion: 0.1.0.0; ProductVersion: 0.1.0
ProductName: MX-V2 R13F Worker Protocol
Publisher/signature status: UNSIGNED

## Privacy

The reviewed Worker source implements a local stdin/stdout
protocol and contains no explicit networking or telemetry.
This statement must be rechecked for each release.

## Pending actions

- Confirm and activate signing approval roles
- Verify GitHub repository protection and review settings
- Configure signing-service metadata restrictions after acceptance
- Complete remaining publication-security checks
- Publish an authorized documented OSS release
- Apply to SignPath Foundation
- Configure trusted build origin and signing policy

Application status: NOT SUBMITTED
Production gate: CLOSED
