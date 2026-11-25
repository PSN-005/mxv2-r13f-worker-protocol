# MX-V2 R13F Worker protocol — OSS review candidate

A small standalone Windows x64 command-line Worker implementing an ASCII
stdin/stdout PING/PONG protocol. This repository intentionally contains no
Broker service, deployment gates, private keys, signed policies, production
credentials, or protected Windows state.

**Status:** unsigned development candidate; not a trusted release.

## Protocol

Start `R13F.Worker.CompileOnly.exe --mx-worker-stdio-r13`. Send one LF-terminated
line `MXV2_R13F_PING ` followed by exactly 64 uppercase hexadecimal characters.
It emits `MXV2_R13F_PONG ` followed by the same nonce and LF; exit code `0`.
Wrong mode, prefix, or nonce format return `64`, `65`, or `66`, respectively.

## Build and test

Use GitHub Actions **Windows x64 Worker protocol** on a GitHub-hosted Windows
runner. It publishes a framework-dependent `win-x64` single-file executable
and runs four protocol-only tests. No privileged services or production gates
are involved. The Windows environment needs .NET 10 installed.

## Code signing policy

Signing is **not active**. This is a source-and-CI candidate for possible
future application to SignPath Foundation. Do not claim a SignPath certificate
or publish any signed release until accepted and origin verification is configured.
Refer to [CODE-SIGNING-POLICY.md](CODE-SIGNING-POLICY.md).

## Release readiness

Apache-2.0 has been approved for this isolated Worker only.
Before public release: confirm copyright and attribution, complete the
remaining source/history and disclosure review, verify release controls,
and explicitly authorize publication. Signing is not yet active.
