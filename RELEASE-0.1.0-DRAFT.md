# MX-V2 R13F Worker Protocol v0.1.0

Status: DRAFT - NOT PUBLISHED

## About

An isolated Windows x64 command-line Worker that implements
a small ASCII stdin/stdout PING/PONG protocol.

This release does not include the protected MX-V2 Broker,
deployment gates, signing credentials, or production services.

## Requirements

- Windows x64
- .NET 10 runtime

## Verified qualification

- Historical .NET 8 protocol tests: PASS 4/4
- Historical .NET 8 version metadata: PASS
- Product version: 0.1.0
- File version: 0.1.0.0
- Historical .NET 8 CI commit: dc1ef942e33d99b5b6ab0d606d22ec3fed48d988

## Candidate artifact

R13F.Worker.CompileOnly.exe

Historical .NET 8 unsigned SHA-256:
0206754F0A6860D29462271800FBCE470FD340A5F4F901D9D09ED79FB8112D7C

.NET 10 Windows CI qualification: PASS
- Protocol tests: PASS 4/4
- Windows version metadata: PASS
- CI run: 45565537177
- CI commit: c6bf225acbea8b811fc850dd13ae5eea12c474b7

Current .NET 10 unsigned SHA-256:
339B2E39C6C842F7B13AA51C42BA2158D566BBDECCBD6E4F50ED95E565BA5784

Independent artifact verification (R1C30): PASS
- CI run: 45565537177
- Downloaded artifact contains exactly one expected executable
- Executable size: 170064 bytes
- Downloaded SHA-256 matches the Windows CI record
- This check does not establish a trusted publisher signature

## Security and release status

- License: Apache-2.0
- Code signing: NOT ACTIVE
- Smart App Control acceptance: NOT ESTABLISHED
- Protected Broker admission: NOT ATTEMPTED
- Production authorization: CLOSED

This is a development-only protocol Worker.
A successful protocol test is not production authorization.

## Publication checklist

- [ ] Complete final source and dependency review
- [ ] Confirm copyright and attribution notices
- [ ] Finalize public code-signing and privacy policy
- [ ] Confirm release and signing approval arrangements
- [ ] Approve the exact public repository contents
- [ ] Approve release publication

SignPath Foundation application: NOT SUBMITTED.
