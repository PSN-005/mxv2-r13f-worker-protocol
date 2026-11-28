# Code signing policy

The MX-V2 R13F Worker Protocol v0.1.0 executable is unsigned. Zebedee Inter plans to apply to SignPath Foundation for open-source code signing.

## Scope and approval

This policy covers `R13F.Worker.CompileOnly.exe`, built from the standalone Worker repository. [PSN-005](https://github.com/PSN-005) is the maintainer, contribution reviewer, and designated release-signing approver. The maintainer reviews changes from other contributors and approves each signing request manually. Signing-service activation and origin verification are pending.

Each Windows build must identify its source commit and CI run. The release page records the executable’s SHA-256 and signing status. A build may be submitted for signing after the service has been approved and verified build origin is configured.

## Privacy

The Worker reads its request from standard input and writes the response to standard output. Its application code initiates no network requests or telemetry.
